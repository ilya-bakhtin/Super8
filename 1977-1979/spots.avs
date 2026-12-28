# spots.avs - dust and scratch removal for the 1977-1979 B&W scans, used by deshake pass 2 (two renders):
#   vNNN-1.avs: raw clip -> deScratchFilm(pass-1 log) -> deScratchMC -> Deshaker -> vNNNd.mp4 (lossless)
#   vNNN-2.avs: vNNNd.mp4 -> spotRemoveMC -> Filter (SMDegrain, thSAD 400) -> vNNNf.mp4
#   (in one script it was far too slow: Deshaker is serialized and re-runs its 30-frame pre-roll for the
#   out-of-order requests of temporal filters after it; tests\2026-12-16-pipeline\NOTES.md)
# Developed 2026-12-15/16 in N:\Media\video\Super8\wrk\1977-1979\tests\2026-12-15-spots (NOTES.md there: method,
# measurements, rejected variants). This file = tune\spots_test5.avsi of 2026-12-16: the rendered "film" variant
# (tune\spots_test5_film1.avsi) + the option prop of deScratchFilm (default 0 = off, output identical).
# Plugins: mvtools2 (+ DePan, DePanEstimate), masktools2, RgTools, DeScratch; AviSynth+ 3.7 (Expr, ScriptClip, for).
#
# Luma: the colour stage of the B&W clips keeps only Y. Input 8-bit Y8 or YV24; YV24 chroma is copied unless chroma = true
# (colour film, 2026-12-21): the pixels whose luma is replaced also get new chroma, from the compensated neighbours
# (spotRemoveMC) or by removing the line's chroma profile (deScratchMC, deScratchFilm; see scratchChromaFix).
# Both functions only accept a change that the motion-compensated neighbour frames confirm:
#
# spotRemoveMC - dust, hair and other one-frame defects; meant for the stabilised clip (after Deshaker).
#   A pixel is replaced by the mean of the compensated previous and next frame when it differs from both
#   by more than thr in the same direction (both darker or both brighter) and the two neighbours agree
#   within agree (fast motion / occlusion: they disagree -> left alone). Only small areas are replaced:
#   whatever survives maxr erosions (exposure jumps, unmatched motion) is kept. Detection runs on a 3x3
#   median of the frames, so single-pixel grain does not count.
#
# deScratchMC - vertical scratches; meant for the raw clip (before Deshaker), where scratches are vertical.
#   DeScratch proposes corrections; a correction is accepted only where it brings the pixel closer to both
#   compensated neighbours. A real vertical edge of the scene moves with the picture, so it is in the
#   compensated neighbours at the same place -> the correction makes it worse -> rejected. A scratch stays
#   fixed in the film frame, so in the compensated neighbours it is somewhere else -> accepted. The vote
#   is averaged along the line (vlen pixels vertically) so a line is accepted or rejected as a whole.
#   A scratch while the camera does not move cannot be told from scene detail and stays.
#
# Test copy 4 (2026-12-16): test copy 3 (= fix3) + findability test (find, fbad, frange, fth; show = 5).
# Test copy 3 (2026-12-16): clip-edge frames use the two frames on the available side; large regions dropped by the size
#   test (moving objects) come back only with a dirt-like core (wide, widef, sharp, focus), growing at most fgrow px;
#   detections with both polarities side by side (blur, shifted edges) are dropped (bipol); the replacement is
#   level-matched (lvl) and soft-edged (feather). show = 3: hole-finder diagnostic.
#
# show: 9 = bright-object guard (0 = not replaced, 128 = given back, 192 = replaced, bright detection, 255 = replaced, other)
# show: 8 = debug masks stacked vertically: detection, low (size test map), big (survives maxr), wl (wide test), add-back
#          cores, sharp edges, add-back, final
# show: 7 = boundary test (red = detection replaced, green = continues into a moving object: kept, blue = continuing ring px)
# show: 6 = findability classes (green = found, kept; yellow = matched but the context test failed; red = not matched)
# show: 5 = findability (red = detected and in neither neighbour: replaced, green = detected but found in a neighbour: kept)
# show: 4 = polarity (red = darker than both neighbours, blue = brighter, green = replaced only via the add-back / grow)
# deScratchMC show: 3 = persistent test (yellow = accepted and voted persistent, green = accepted by the motion test only,
#          magenta = voted persistent but dropped by the vertical vote, blue = rejected candidate)
# show: 0 = result, 1 = mask (Y8: 255 replaced / for deScratchMC 255 accepted, 128 rejected),
#       2 = review overlay (YV24, original luma; spots red; scratches accepted green, rejected blue)

# clip edges: 255 where both references of the first frame (frames 1, 2) and of the last frame (n-2, n-3) come from inside
# their picture (16 px border band excluded, then 2 px safety); all other frames 255
function edgeValid(clip y, clip sa, clip bv, clip b2, clip fv, clip f2, int pel)
{
    n  = y.FrameCount
    v  = Expr(y, "sx 16 < sx " + string(y.Width - 16) + " >= | sy 16 < | sy " + string(y.Height - 16) + " >= | 0 255 ?")
    sv = v.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1, levels = 1)
    o0 = Expr(v.MCompensate(sv, bv, thSCD1 = 10000, thSCD2 = 255), v.MCompensate(sv, b2, thSCD1 = 10000, thSCD2 = 255), "x 250 >= y 250 >= & 255 0 ?")
    o1 = Expr(v.MCompensate(sv, fv, thSCD1 = 10000, thSCD2 = 255), v.MCompensate(sv, f2, thSCD1 = 10000, thSCD2 = 255), "x 250 >= y 250 >= & 255 0 ?")
    ok = o0.Trim(0, -1) + Expr(v, "255").Trim(1, -(n - 2)) + o1.Trim(n - 1, -1)
    return ok.mt_inpand().mt_inpand()
}

function spotRemoveMC(clip c, int "thr", float "tex", int "agree", int "maxr", int "grow", int "blksize", int "pel", int "show", \
                      float "lowf", int "wide", float "widef", int "sharp", float "focus", int "fgrow", int "bipol", float "blurk", float "sharpk", float "edgeb", int "edsad", int "edband", int "edlev", int "edtrust", int "edsharp", int "edsize", int "find", int "fbad", int "frange", float "fth", bool "fboth", int "fzone", int "fero", int "fseed", int "fctx", float "fk", bool "fspread", int "fsharp", int "cont", float "cmarg", float "cfrac", \
                      int "feather", int "lvl", bool "chroma", int "bguard", float "bgk", int "bgo", int "bgseed", int "bgb", bool "bgmc", int "bgdk")
{
    thr     = default(thr, 20)
    tex     = default(tex, 0.25)             # + tex * local contrast (3x3 range of the neighbours): textures need more
    agree   = default(agree, 12)
    maxr    = default(maxr, 10)
    lowf    = default(lowf, 0.5)             # size test on the region darker / brighter than both neighbours by lowf * threshold (no agree
                                             # test): a moving object forms one large region, dust stays small; 1 = size test on the detection
    wide    = default(wide, 24)              # large regions dropped by the size test come back when they have a core darker / brighter
                                             # than everything within +-wide px of both neighbours (dirt: nowhere nearby); 0 = off
    widef   = default(widef, 1.0)            #   ... by widef * threshold
    sharp   = default(sharp, 40)             #   ... touching (within 3 px) an edge with 3x3 range > sharp (dirt is in focus); 0 = off
    focus   = default(focus, 0.0)            #   ... where the 3x3 range is also >= focus * the 11x11 range (sharp, not just contrasty); 0 = off
    fgrow   = default(fgrow, 0)              #   ... and grow at most fgrow px from the core inside the dropped region; 0 = no limit (a cap of 16
                                             #       lost hair segments and blob rims, v391 39-40 / 65, v32 11)
    bipol   = default(bipol, 0)              # drop detections that have the opposite polarity within bipol px (darker AND brighter
                                             # side by side = blur or a shifted edge, not dust); 0 = off
    blurk   = default(blurk, 0)              # drop detections where the frame is locally less sharp than both neighbours (15x15 mean of the
                                             # 3x3 range < blurk x the neighbour's): blurred frame between sharp ones; 0 = off
    sharpk  = default(sharpk, 1.1)           #   ... unless the detection also has a part that is sharper than both (> sharpk x: the dirt's edge)
    edgeb   = default(edgeb, 0.15)           # first / last frame (compared with two frames on one side): left untreated when more than
                                             # edgeb of the replaced area is where the frame is less sharp (ratio < 0.8) than the
                                             # neighbours (blurred first frame of a pan, v9: 26 %; other edge frames 0-7 %); 0 = no check
    edsad   = default(edsad, 2500)           # first / last frame: compensated blocks with SAD (per 8x8) above edsad are not trusted
    # first / last frame (references on one side only), 2026-12-22 (033-064 render: dust kept on edge frames, grain and motion
    # blotches replaced; tests\2026-12-22-edge-dust on the NAS):
    edlev   = default(edlev, 64)             #   the references are level-matched to the frame (their difference, clipped to +-24, averaged
                                             #   over about edlev x edlev px): a brightness step at a camera start / stop (6-14 levels, v57
                                             #   141, v64 325) let the grain pass the threshold over large areas (10 % of the frame); 0 = off
    edtrust = default(edtrust, 60)           #   a large speck raises its own block's SAD above edsad and was kept (v48 52): detections from a
                                             #   second pass without the edsad gate (except in a border band of edband px) are added, but only
                                             #   components with a sharp edge (3x3 range of the median > edtrust; dust is in focus, a moving
                                             #   soft shape is not, v57 141); 0 = off
    edband  = default(edband, 160)           #   ... border band of the second pass, where content enters / leaves during a pan (v9 20)
    edsharp = default(edsharp, 60)           #   detections that survive edsize erosions are replaced only when they have a sharp edge (3x3
    edsize  = default(edsize, 5)             #   range of the median > edsharp): motion and compensation blotches are large and soft (v52 0,
                                             #   v33 0 coat edge); smaller specks as on the other frames; 0 = off
    find    = default(find, 32)              # findability: block size of a free motion search (no coherence penalty, wide search for
                                             # badly matching blocks); a detection must also stand out from both neighbours compensated
                                             # with it. A moving object the smooth vectors could not follow is still in a neighbour,
                                             # displaced, and is found; dust is in neither. Also gates the add-back cores. 0 = off
    fbad    = default(fbad, 600)             #   free blocks matching worse than SAD fbad (per 8x8) get a wide search ...
    frange  = default(frange, 32)            #   ... of radius frange px (UMH)
    fth     = default(fth, 1.0)              #   found = within fth * threshold of a free-compensated neighbour
    fboth   = default(fboth, false)          #   ... of both neighbours (a coincidental match in texture or another speck is unlikely on
                                             #   both sides); false = of either
    fzone   = default(fzone, 0)              #   ... only within fzone px of areas that differ from ONE smooth-compensated neighbour
                                             #   (moving objects); elsewhere detections are judged as without the test; 0 = everywhere
    fero    = default(fero, 2)               #   ... one-sided areas narrower than 2 * fero + 1 px do not count (dust in a neighbour)
    fctx    = default(fctx, 41)              #   ... and only where the free match also explains the context: mean residual in a
                                             #   fctx x fctx window outside the detections (+2 px) below fk x that of the smooth
                                             #   compensation (a moving object: its other parts; dust near one: the background); 0 = off
    fk      = default(fk, 0.6)
    fsharp  = default(fsharp, 50)            #   ... never for detections with a sharp pixel (3x3 range > fsharp within 1 px): hairs, scratches
                                             #   and dust are in focus, fast moving parts are motion-blurred; 0 = off
    fspread = default(fspread, true)         #   ... the context confirmation spreads over the connected detected pixels that the free
                                             #   match explains (inside of a large moving part has only background as context)
    fseed   = default(fseed, 0)              #   ... whole detected components are replaced when they contain fseed or more not-found
                                             #   pixels within a 9x9 window (no half-removed hairs); 0 = decided per pixel
    cont    = default(cont, 0)               # boundary test: detections whose boundary is (partly) caused by the neighbours, which have an
                                             # edge there while the frame does not (the inside of a moving object: the hole continues into
                                             # the rest of the leg), are not replaced; dust, hair, scratches have an edge all around in the
                                             # frame. Window size (px), 0 = off
    cmarg   = default(cmarg, 0.25)           #   ring pixel (1 px outside the detection) continues when its 3x3 range in the frame is below
                                             #   that of the neighbours by cmarg x threshold
    cfrac   = default(cfrac, 0.3)            #   ... detections with at least cfrac of the ring within the window continuing (the inside of
                                             #   larger ones inherits it)
    grow    = default(grow, 2)
    feather = default(feather, 2)            # soft edge of the replaced area (px); 0 = hard
    lvl     = default(lvl, 12)               # replacement level-matched to the frame within +-lvl px around the patch; 0 = off
    bguard  = default(bguard, 0)             # bright-object guard (2026-12-28, tests\2026-12-27-v172-flowers): radius in px, 0 = off.
                                             # A replaced bright piece is given back when its bright structure (top-hat) is also in
                                             # the previous and in the next frame within bguard px (flowers, buttons that flicker or
                                             # move: present in the neighbours, only not at the same place)
    bgk     = default(bgk, 0.5)              # guard: the neighbours' top-hat must reach bgk x the frame's
    bgo     = default(bgo, 6)                # guard: top-hat opening radius (px): structures up to ~2 bgo wide count
    bgseed  = default(bgseed, 3)             # guard: a piece is given back when >= bgseed of a 5x5 window pass the test
    bgb     = default(bgb, 0)                # guard: top-hats box-blurred over (2 bgb + 1)^2 px: solid blobs count, grain peaks not
    bgmc    = default(bgmc, false)           # guard: neighbours = the free-search compensated frames (find > 0), not the raw ones
    bgdk    = default(bgdk, 0)               # guard: > 0: a bright piece within bgdk px of a dark detection is not given back (blotch)
    chroma  = default(chroma, false)         # YV24: the replaced pixels also get the mean of the compensated neighbours' U and V
                                             # (same vectors and clip-edge handling as the luma, no level matching); false = chroma kept
    blksize = default(blksize, 16)
    pel     = default(pel, 2)
    show    = default(show, 0)
    Assert(c.BitsPerComponent == 8 && (c.IsY || (c.Is444 && !c.IsRGB)), "spotRemoveMC: input must be 8-bit Y8 or YV24")

    y  = c.ExtractY
    ys = y.RemoveGrain(4)                       # 3x3 median: detection ignores single-pixel grain
    n  = y.FrameCount

    sa = ys.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1)
    bv = sa.MAnalyse(isb = true,  delta = 1, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
    fv = sa.MAnalyse(isb = false, delta = 1, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
    sr = y.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1, levels = 1)
    bc = y.MCompensate(sr, bv, thSCD1 = 10000, thSCD2 = 255)    # next frame moved onto this one (bv: isb = true)
    fc = y.MCompensate(sr, fv, thSCD1 = 10000, thSCD2 = 255)    # previous frame moved onto this one
    bs = ys.MCompensate(sa, bv, thSCD1 = 10000, thSCD2 = 255)
    fs = ys.MCompensate(sa, fv, thSCD1 = 10000, thSCD2 = 255)
    if (n >= 3) {
        # clip edges: frame 0 has no previous frame and the last one no next frame (MCompensate returns the frame itself,
        # so nothing would be detected): use the frame after the next one / before the previous one instead
        b2 = sa.MAnalyse(isb = true,  delta = 2, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
        f2 = sa.MAnalyse(isb = false, delta = 2, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
        # blocks that match badly keep the frame's own content (thSAD): nothing is detected there (in the second pass of edtrust
        # only within edband px of the picture border)
        inner = (edtrust == 0 && edband > 0) ? Expr(y, "sx " + string(edband) + " < sx " + string(y.Width - edband) + " >= | sy " + string(edband) + \
                                     " < | sy " + string(y.Height - edband) + " >= | 0 255 ?") : Undefined()
        fc = spotEdgeMC(y, sr, b2, edsad, inner).Trim(0, -1) + fc.Trim(1, 0)
        fs = spotEdgeMC(ys, sa, b2, edsad, inner).Trim(0, -1) + fs.Trim(1, 0)
        bc = spotEdgeMC(y, sr, bv, edsad, inner).Trim(0, -1) + bc.Trim(1, 0)
        bs = spotEdgeMC(ys, sa, bv, edsad, inner).Trim(0, -1) + bs.Trim(1, 0)
        bc = bc.Trim(0, -(n - 1)) + spotEdgeMC(y, sr, f2, edsad, inner).Trim(n - 1, -1)
        bs = bs.Trim(0, -(n - 1)) + spotEdgeMC(ys, sa, f2, edsad, inner).Trim(n - 1, -1)
        fc = fc.Trim(0, -(n - 1)) + spotEdgeMC(y, sr, fv, edsad, inner).Trim(n - 1, -1)
        fs = fs.Trim(0, -(n - 1)) + spotEdgeMC(ys, sa, fv, edsad, inner).Trim(n - 1, -1)
        # content entering the picture (frame 0: leaving it) during a pan is in neither frame on the available side: where a
        # reference pixel comes from the reference's border band or beyond, the frame's own content is used (nothing detected)
        ok = edgeValid(y, sa, bv, b2, fv, f2, pel)
        bc = mt_merge(y, bc, ok, luma = true)
        fc = mt_merge(y, fc, ok, luma = true)
        bs = mt_merge(ys, bs, ok, luma = true)
        fs = mt_merge(ys, fs, ok, luma = true)
        if (edlev > 0) {
            bc = spotEdgeLevel(y, bc, ys, bs, edlev)
            fc = spotEdgeLevel(y, fc, ys, fs, edlev)
            bs = spotEdgeLevel(ys, bs, ys, bs, edlev)
            fs = spotEdgeLevel(ys, fs, ys, fs, edlev)
        }
        if (edtrust > 0) {
            edb = edband
            innerT = Expr(y, "sx " + string(edb) + " < sx " + string(y.Width - edb) + " >= | sy " + string(edb) + " < | sy " + \
                             string(y.Height - edb) + " >= | 0 255 ?")
            bcT = spotEdgeMC(y, sr, bv, edsad, innerT).Trim(0, -1) + bc.Trim(1, -(n - 2)) + spotEdgeMC(y, sr, f2, edsad, innerT).Trim(n - 1, -1)
            fcT = spotEdgeMC(y, sr, b2, edsad, innerT).Trim(0, -1) + fc.Trim(1, -(n - 2)) + spotEdgeMC(y, sr, fv, edsad, innerT).Trim(n - 1, -1)
            bcT = mt_merge(y, bcT, ok, luma = true)
            fcT = mt_merge(y, fcT, ok, luma = true)
            if (edlev > 0) {
                bcT = spotEdgeLevel(y, bcT, y, bcT, edlev)
                fcT = spotEdgeLevel(y, fcT, y, fcT, edlev)
            }
        }
    }

    # compare with the 3x3 min / max of each neighbour: a 1-pixel compensation error on an edge does not count
    bmin = bs.mt_inpand()
    bmax = bs.mt_expand()
    fmin = fs.mt_inpand()
    fmax = fs.mt_expand()
    act = Expr(bmax, bmin, fmax, fmin, "x y - z a - max")
    th = "e " + string(tex) + " * " + string(thr) + " + TH^ "
    ag = "c d - abs " + string(agree) + " < & 255 0 ?"
    md = Expr(ys, bmin, bmax, fmin, fmax, bs, fs, act, th + "y x - TH > a x - TH > & " + ag)    # darker than both neighbours
    mb = Expr(ys, bmin, bmax, fmin, fmax, bs, fs, act, th + "x z - TH > x b - TH > & " + ag)    # brighter than both
    m  = Expr(md, mb, "x y max")
    m0 = m
    mbg0 = mb                                # guard: bright and dark detections
    mdg0 = md
    if (find > 0) {
        bF  = sa.MAnalyse(isb = true,  delta = 1, blksize = find, overlap = find / 2, search = 3, truemotion = false, badSAD = fbad, badrange = frange)
        fF  = sa.MAnalyse(isb = false, delta = 1, blksize = find, overlap = find / 2, search = 3, truemotion = false, badSAD = fbad, badrange = frange)
        bsF = ys.MCompensate(sa, bF, thSCD1 = 10000, thSCD2 = 255)
        fsF = ys.MCompensate(sa, fF, thSCD1 = 10000, thSCD2 = 255)
        if (n >= 3) {
            fsF = bsF.Trim(0, -1) + fsF.Trim(1, 0)                  # frame 0: found in the next frame
            bsF = bsF.Trim(0, -(n - 1)) + fsF.Trim(n - 1, -1)        # last frame: found in the previous frame
        }
        g   = m                                                       # detected
        okb = Expr(ys, "255")
        okf = okb
        if (fctx > 0) {
            ex  = m.mt_expand().mt_expand()
            kc  = ""
            for (i = 1, fctx) { kc = kc + "1 " }
            wc  = Expr(ex, "x 0 > 0 1 ?", format = "Y32").mt_convolution(horizontal = kc, vertical = kc)
            csb = Expr(ys, bs,  ex, "z 0 > 0 x y - abs ?", format = "Y32").mt_convolution(horizontal = kc, vertical = kc)
            cfb = Expr(ys, bsF, ex, "z 0 > 0 x y - abs ?", format = "Y32").mt_convolution(horizontal = kc, vertical = kc)
            csf = Expr(ys, fs,  ex, "z 0 > 0 x y - abs ?", format = "Y32").mt_convolution(horizontal = kc, vertical = kc)
            cff = Expr(ys, fsF, ex, "z 0 > 0 x y - abs ?", format = "Y32").mt_convolution(horizontal = kc, vertical = kc)
            rt  = "z 0.05 > y z / 2 + " + string(fk) + " x z / 2 + * < & 255 0 ?"    # context mean residual free < fk x smooth
            okb = Expr(csb, cfb, wc, rt, format = "Y8")
            okf = Expr(csf, cff, wc, rt, format = "Y8")
            if (n >= 3) {
                okf = okb.Trim(0, -1) + okf.Trim(1, 0)
                okb = okb.Trim(0, -(n - 1)) + okf.Trim(n - 1, -1)
            }
        }
        op = fboth ? " & " : " | "
        pre = "c " + string(tex) + " * " + string(thr) + " + " + string(fth) + " * TH^ "
        pm  = Expr(ys, bsF.mt_inpand(), bsF.mt_expand(), fsF.mt_inpand(), fsF.mt_expand(), act, g, \
                   pre + "x y TH - >= x z TH + <= & x a TH - >= x b TH + <= &" + op + "d 0 > & 255 0 ?")             # detected, matched
        fd  = Expr(ys, bsF.mt_inpand(), bsF.mt_expand(), fsF.mt_inpand(), fsF.mt_expand(), act, okb, okf, g, \
                   pre + "x y TH - >= x z TH + <= & d 0 > & x a TH - >= x b TH + <= & e 0 > &" + op + "f 0 > & 255 0 ?")  # + context
        if (fctx > 0 && fspread) { fd = mt_hysteresis(fd, pm) }
        if (fsharp > 0) {
            md1 = m.mt_expand()
            shc = mt_hysteresis(Expr(md1, ys.mt_expand(), ys.mt_inpand(), "x 0 > y z - " + string(fsharp) + " > & 255 0 ?"), md1)
            fd  = Expr(fd, shc, "y 0 > 0 x ?")                        # sharp components are dirt
        }
        nf  = Expr(fd, "x 0 > 0 255 ?")                               # 255 = found in neither (fboth: not in both) neighbour
        if (fzone > 0) {
            one = Expr(ys, bs, fs, act, "a " + string(tex) + " * " + string(thr) + " + TH^ x y - abs TH > x z - abs TH > - abs 0.5 > 255 0 ?")
            zn = one
            for (i = 1, fero) { zn = zn.mt_inpand() }
            for (i = 1, fzone + fero) { zn = zn.mt_expand() }
            nf = Expr(nf, zn, "y 0 > x 255 ?")                       # outside the zone nothing counts as found
        }
        nfz = nf                                                      # the add-back cores are gated per core (below)
        if (show == 6) {
            cls = Expr(m0, nfz, pm, "x 0 = 0 y 0 = 1 z 0 > 2 3 ? ? ?")    # 1 found, 2 matched but context failed, 3 not matched
            u6  = Expr(cls, "x 1 = 60 x 2 = 40 x 3 = 90 128 ? ? ?")
            v6  = Expr(cls, "x 1 = 60 x 2 = 160 x 3 = 230 128 ? ? ?")
        }
        if (fseed > 0) {
            k9 = "1 1 1 1 1 1 1 1 1"
            un = Expr(m, nf, "x 0 > y 0 > & 255 0 ?")
            sd = Expr(un, un.mt_convolution(horizontal = k9, vertical = k9), "x 0 > y " + string(255.0 * fseed / 81 - 0.5) + " > & 255 0 ?")
            nf = mt_hysteresis(sd, m)                                 # whole components with a solid not-found part
        }
        md = Expr(md, nf, "x y min")
        mb = Expr(mb, nf, "x y min")
        m  = Expr(md, mb, "x y max")
    }

    if (cont > 0) {
        r3f  = Expr(ys.mt_expand(), ys.mt_inpand(), "x y -")
        ring = Expr(m.mt_expand(), m, "x 0 > y 0 = & 255 0 ?")
        cp   = Expr(ring, r3f, act, "x 0 > y z z " + string(tex) + " * " + string(thr) + " + " + string(cmarg) + " * - < & 255 0 ?")
        kq   = ""
        for (i = 1, cont) { kq = kq + "1 " }
        rr   = Expr(ring, "x 0 > 1 0 ?", format = "Y32").mt_convolution(horizontal = kq, vertical = kq)
        rc   = Expr(cp,   "x 0 > 1 0 ?", format = "Y32").mt_convolution(horizontal = kq, vertical = kq)
        exm  = Expr(m, rr, rc, "x 0 > y 0 > & z y 0.000001 max / " + string(cfrac) + " > & 255 0 ?", format = "Y8")
        nir  = Expr(m, rr, "x 0 > y 0 <= & 255 0 ?", format = "Y8")    # inside of a large detection: no ring in the window
        exm  = mt_hysteresis(exm, Expr(exm, nir, "x y max"))
        mc0  = m
        md   = Expr(md, exm, "y 0 > 0 x ?")
        mb   = Expr(mb, exm, "y 0 > 0 x ?")
        m    = Expr(md, mb, "x y max")
    }

    # size test: whatever survives maxr erosions is a moving object (or an exposure jump), not dust
    low = lowf < 1 ? Expr(ys, bmin, bmax, fmin, fmax, act, "c " + string(tex) + " * " + string(thr) + " + " + string(lowf) + " * TH^ " + \
                          "y x - TH > a x - TH > & x z - TH > x b - TH > & | 255 0 ?") : m
    big = low
    for (i = 1, maxr) { big = big.mt_inpand() }
    for (i = 1, maxr + grow + 1) { big = big.mt_expand() }
    small  = Expr(m, big, "y 0 > 0 x ?")
    smallr = Expr(m0, big, "y 0 > 0 x ?")                     # without the find / boundary exemptions: for the edge-frame gate
    if (wide > 0) {
        # large dirt blobs: a moving object is still in the neighbour frames nearby, dirt is nowhere
        bwmin = bs
        bwmax = bs
        fwmin = fs
        fwmax = fs
        for (i = 1, wide) {
            bwmin = bwmin.mt_inpand()
            bwmax = bwmax.mt_expand()
            fwmin = fwmin.mt_inpand()
            fwmax = fwmax.mt_expand()
        }
        wl = Expr(ys, bwmin, bwmax, fwmin, fwmax, act, bs, fs, "c " + string(tex) + " * " + string(thr) + " + " + string(widef) + " * TH^ " + \
                  "y x - TH > a x - TH > & x z - TH > x b - TH > & | d e - abs " + string(agree) + " < & 255 0 ?")
        bigl = Expr(low, big, "x 0 > y 0 > & 255 0 ?")             # the large regions the size test dropped
        core = Expr(wl, bigl, "x 0 > y 0 > & 255 0 ?").mt_inpand().mt_inpand().mt_expand().mt_expand()   # a solid core, not stray edge pixels
        corer = core
        if (find > 0) {
            # an object that moved more than wide px (v9 15 head) is still found by the free search: only cores with a solid part
            # that is in neither neighbour come back
            core = mt_hysteresis(Expr(core, nfz, "x 0 > y 0 > & 255 0 ?").mt_inpand().mt_expand(), core)
        }
        edg = core
        if (sharp > 0) {
            r3  = Expr(ys.mt_expand(), ys.mt_inpand(), "x y -")
            edg = Expr(r3, "x " + string(sharp) + " > 255 0 ?")
            if (focus > 0) {
                wmax = ys
                wmin = ys
                for (i = 1, 5) {
                    wmax = wmax.mt_expand()
                    wmin = wmin.mt_inpand()
                }
                edg = Expr(edg, r3, wmax, wmin, "x 0 > y z a - 1 max / " + string(focus) + " >= & 255 0 ?")
            }
        }
        back   = spotAddBack(core, bigl, edg, sharp > 0, fgrow)
        backr  = find > 0 ? spotAddBack(corer, bigl, edg, sharp > 0, fgrow) : back
        small  = Expr(small, back, "x y max")
        smallr = Expr(smallr, backr, "x y max")
    }
    if (bipol > 0) {
        # blur / edge shift: a blurred frame between sharp neighbours (camera shake, the first frame of a pan) is brighter than
        # both on the dark side of each edge and darker on the bright side; dust and hair have one polarity
        nd = md
        nb = mb
        for (i = 1, bipol) {
            nd = nd.mt_expand()
            nb = nb.mt_expand()
        }
        bp  = Expr(md, nb, mb, nd, "x 0 > y 0 > & z 0 > a 0 > & | 255 0 ?").mt_expand().mt_expand()
        bad = mt_hysteresis(Expr(bp, small, "x 0 > y 0 > & 255 0 ?"), small)    # whole components touching such a pair
        small = Expr(small, bad, "y 0 > 0 x ?")
    }
    k15  = "1 1 1 1 1 1 1 1 1 1 1 1 1 1 1"
    e0   = Expr(ys.mt_expand(), ys.mt_inpand(), "x y -").mt_convolution(horizontal = k15, vertical = k15)
    eb   = Expr(bmax, bmin, "x y -").mt_convolution(horizontal = k15, vertical = k15)
    ef   = Expr(fmax, fmin, "x y -").mt_convolution(horizontal = k15, vertical = k15)
    if (blurk > 0) {
        blr  = Expr(e0, eb, ef, small, "x 3 + y z min 3 + / " + string(blurk) + " < a 0 > & 255 0 ?")
        shp  = Expr(e0, eb, ef, small, "x 3 + y z max 3 + / " + string(sharpk) + " > a 0 > & 255 0 ?")
        bad  = Expr(mt_hysteresis(blr, small), mt_hysteresis(shp, small), "x 0 > y 0 = & 255 0 ?")
        small = Expr(small, bad, "y 0 > 0 x ?")
    }
    for (i = 1, grow) {
        small  = small.mt_expand()
        smallr = smallr.mt_expand()
    }
    if (edgeb > 0 && n >= 3) {
        # runtime check on the first and last frame; AviSynth+ 3.7 ScriptClip cannot see function locals: numbered globals
        try { sid = spot_id + 1 } catch (err) { sid = 1 }
        global spot_id = sid
        pf = "spot" + string(sid) + "_"
        Eval("global " + pf + "m = smallr")
        Eval("global " + pf + "b = Expr(e0, eb, ef, smallr, " + chr(34) + "x 3 + y z min 3 + / 0.8 < a 0 > & 255 0 ?" + chr(34) + ")")
        Eval("global " + pf + "z = small.BlankClip(color_yuv = 0)")
        small = ScriptClip(small, "(current_frame == 0 || current_frame == " + string(n - 1) + ") && AverageLuma(" + pf + "b) > " + \
                           string(edgeb) + " * AverageLuma(" + pf + "m) ? " + pf + "z : last")
    }

    keepT = Undefined()
    if (edtrust > 0 && n >= 3) {
        t  = c.spotRemoveMC(show = 1, thr = thr, tex = tex, agree = agree, maxr = maxr, grow = grow, blksize = blksize, pel = pel, \
                            lowf = lowf, wide = wide, widef = widef, sharp = sharp, focus = focus, fgrow = fgrow, bipol = bipol, blurk = blurk, \
                            sharpk = sharpk, edgeb = edgeb, edsad = edsad, edband = edb, edlev = edlev, edtrust = 0, edsharp = 0, \
                            find = find, fbad = fbad, frange = frange, fth = fth, fboth = fboth, fzone = fzone, fero = fero, fseed = fseed, \
                            fctx = fctx, fk = fk, fspread = fspread, fsharp = fsharp, cont = cont, cmarg = cmarg, cfrac = cfrac)
        tE = t.Trim(0, -1) + t.BlankClip(length = n - 2, color_yuv = 0) + t.Trim(n - 1, -1)    # only the edge frames are computed (luma 0)
        ex = Expr(tE, small, "x 0 > y 0 = & 255 0 ?")
        sh = Expr(ys.mt_expand(), ys.mt_inpand(), "x y - " + string(edtrust) + " > 255 0 ?")
        keepT = mt_hysteresis(Expr(ex, sh, "x 0 > y 0 > & 255 0 ?"), ex)          # whole extra components with a sharp pixel
        small = Expr(small, keepT, "x y max")
    }
    if (edsharp > 0 && n >= 3) {
        shs = Expr(ys.mt_expand(), ys.mt_inpand(), "x y - " + string(edsharp) + " > 255 0 ?")
        big = small
        for (i = 1, edsize) { big = big.mt_inpand() }
        bigc = mt_hysteresis(big, small)                                          # components with a thick part
        okc  = mt_hysteresis(Expr(small, shs, "x 0 > y 0 > & 255 0 ?"), small)    # components with a sharp pixel
        se  = Expr(small, bigc, okc, "x 0 > y 0 = z 0 > | & 255 0 ?")
        small = se.Trim(0, -1) + small.Trim(1, -(n - 2)) + se.Trim(n - 1, -1)
        keepT = Defined(keepT) ? Expr(keepT, small, "x y min") : keepT
    }
    smallng = small                                                  # before the guard (show = 9)
    if (bguard > 0 && n >= 3) {
        Assert(!bgmc || find > 0, "spotRemoveMC: bgmc needs find > 0")
        pv  = bgmc ? bsF : ys.Trim(2, -1) + ys.Trim(0, n - 2)        # previous frame (frame 0: frame 2)
        nx  = bgmc ? fsF : ys.Trim(1, 0) + ys.Trim(n - 3, -1)         # next frame (last frame: n-3)
        kbg = ""
        for (i = 1, 2 * bgb + 1) { kbg = kbg + "1 " }
        tf  = Expr(ys, ys.mt_inpand_multi(sw = bgo, sh = bgo).mt_expand_multi(sw = bgo, sh = bgo), "x y -")
        tp  = Expr(pv, pv.mt_inpand_multi(sw = bgo, sh = bgo).mt_expand_multi(sw = bgo, sh = bgo), "x y -")
        tn  = Expr(nx, nx.mt_inpand_multi(sw = bgo, sh = bgo).mt_expand_multi(sw = bgo, sh = bgo), "x y -")
        tf  = bgb > 0 ? tf.mt_convolution(horizontal = kbg, vertical = kbg) : tf
        tp  = bgb > 0 ? tp.mt_convolution(horizontal = kbg, vertical = kbg) : tp
        tn  = bgb > 0 ? tn.mt_convolution(horizontal = kbg, vertical = kbg) : tn
        mp  = tp.mt_expand_multi(sw = bguard, sh = bguard)
        mn  = tn.mt_expand_multi(sw = bguard, sh = bguard)
        okg = Expr(mbg0, tf, mp, mn, "x 0 > y 4 > & z y " + string(bgk) + " * >= & a y " + string(bgk) + " * >= & 255 0 ?")
        k5  = "1 1 1 1 1"
        sdg = Expr(okg, okg.mt_convolution(horizontal = k5, vertical = k5), "x 0 > y " + string(255.0 * bgseed / 25 - 0.5) + " > & 255 0 ?")
        kpg = mt_hysteresis(sdg, mbg0)
        if (bgdk > 0) {
            mdx = mdg0.mt_expand_multi(sw = bgdk, sh = bgdk)
            kpg = Expr(kpg, mt_hysteresis(Expr(kpg, mdx, "x 0 > y 0 > & 255 0 ?"), kpg), "y 0 > 0 x ?")   # pieces touching a dark detection
        }
        for (i = 1, grow + 1) { kpg = kpg.mt_expand() }
        small = Expr(small, kpg, "y 0 > 0 x ?")
        keepT = Defined(keepT) ? Expr(keepT, kpg, "y 0 > 0 x ?") : keepT
    }
    rep = Expr(bc, fc, "x y + 2 /")
    if (Defined(keepT)) {
        rep = mt_merge(rep, Expr(bcT, fcT, "x y + 2 /"), keepT, luma = true)
    }
    if (lvl > 0) {
        # level of the replacement matched to the frame: mean difference over the pixels within +-lvl px that are at least
        # 2 px outside the replaced area and differ by less than 12 (no motion, no other dirt); at most +-8, fading out where
        # fewer than 20 % of the window are such pixels (centre of a large patch)
        out = small.mt_expand().mt_expand()
        kl = ""
        for (i = 1, 2 * lvl + 1) { kl = kl + "1 " }
        dn  = Expr(y, rep, out, "x y - D^ D abs 12 < z 0 = & D 0 ?", format = "Y32")    # float: the ring can be sparse
        wn  = Expr(y, rep, out, "x y - abs 12 < z 0 = & 1 0 ?", format = "Y32")
        dnb = dn.mt_convolution(horizontal = kl, vertical = kl)
        wnb = wn.mt_convolution(horizontal = kl, vertical = kl)
        rep = Expr(rep, dnb, wnb, "y z 0.001 max / -8 max 8 min z 5 * 1 min * x +")
    }
    mf = small
    if (feather > 0) {
        kf = ""
        for (i = 1, 2 * feather + 1) { kf = kf + "1 " }
        mf = Expr(small, small.mt_convolution(horizontal = kf, vertical = kf), "x y max")   # full inside, ramp outside
    }
    yr = y.mt_merge(rep, mf, luma = true)
    if (chroma && !c.IsY) {
        # one merge of all three planes (the mask chain is requested once per frame, as for the luma alone)
        e3 = n >= 3
        up = spotMCPlane(c.ExtractU, bv, fv, e3 ? b2 : bv, e3 ? f2 : fv, e3 ? ok : y, pel, edsad, e3, inner = e3 ? inner : Undefined())
        vp = spotMCPlane(c.ExtractV, bv, fv, e3 ? b2 : bv, e3 ? f2 : fv, e3 ? ok : y, pel, edsad, e3, inner = e3 ? inner : Undefined())
        if (Defined(keepT)) {
            up = mt_merge(up, spotMCPlane(c.ExtractU, bv, fv, b2, f2, ok, pel, edsad, true, inner = innerT), keepT, luma = true)
            vp = mt_merge(vp, spotMCPlane(c.ExtractV, bv, fv, b2, f2, ok, pel, edsad, true, inner = innerT), keepT, luma = true)
        }
        rr = CombinePlanes(rep, up, vp, planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8")
        cr = c.mt_merge(rr, mf.ConvertToYV24(), luma = true)
    }

    diag = small
    if (show == 3) {
        # hole finder: replaced pixels within ~12 px of areas that differ from ONE neighbour only (moving objects)
        one = Expr(ys, bs, fs, act, "a " + string(tex) + " * " + string(thr) + " + TH^ x y - abs TH > x z - abs TH > - abs 0.5 > 255 0 ?")
        near = one.mt_inpand().mt_inpand()
        for (i = 1, 14) { near = near.mt_expand() }
        diag = Expr(small, near, "x 0 > y 0 > 255 128 ? 0 ?")
    }

    mbgw = mbg0
    for (i = 1, grow + 1) { mbgw = mbgw.mt_expand() }
    return show == 9 ? Expr(smallng, small, mbgw, "x 0 = 0 y 0 = 128 z 0 > 192 255 ? ? ?") : \
           show == 1 ? small : \
           show == 2 ? CombinePlanes(y, Expr(small, "x 0 > 90 128 ?"), Expr(small, "x 0 > 210 128 ?"), planes = "YUV", \
                                     source_planes = "YYY", pixel_type = "YUV444P8") : \
           show == 3 ? diag : \
           show == 8 ? StackVertical(m0, low, big, wl, corer, edg, back, small) : \
           show == 6 ? CombinePlanes(y, u6, v6, planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8") : \
           show == 7 ? CombinePlanes(y, Expr(mc0, m, cp, "z 0 > 200 x 0 > y 0 = & 60 x 0 > 90 128 ? ? ?"), \
                                     Expr(mc0, m, cp, "z 0 > 60 x 0 > y 0 = & 60 x 0 > 230 128 ? ? ?"), planes = "YUV", \
                                     source_planes = "YYY", pixel_type = "YUV444P8") : \
           show == 5 ? CombinePlanes(y, Expr(m0, m, small, "x 0 > y 0 > & 90 x 0 > 60 128 ? ?"), \
                                     Expr(m0, m, small, "x 0 > y 0 > & 230 x 0 > 60 128 ? ?"), planes = "YUV", source_planes = "YYY", \
                                     pixel_type = "YUV444P8") : \
           show == 4 ? CombinePlanes(y, Expr(md, mb, small, "x 0 > 70 y 0 > 230 z 0 > 128 128 ? ? ?"), \
                                     Expr(md, mb, small, "x 0 > 230 y 0 > 70 z 0 > 60 128 ? ? ?"), planes = "YUV", source_planes = "YYY", \
                                     pixel_type = "YUV444P8") : \
           (c.IsY ? yr : chroma ? cr : CombinePlanes(yr, c, c, planes = "YUV", source_planes = "YUV", pixel_type = "YUV444P8")).propCopy(c)
}

# add-back of the large regions the size test dropped: cores (with a sharp edge within 3 px when usesharp), grown inside bigl
function spotAddBack(clip core, clip bigl, clip edg, bool usesharp, int fgrow)
{
    seed = core
    if (usesharp) {
        cz   = Expr(core.mt_expand().mt_expand().mt_expand(), bigl, "x y min")   # the core and 3 px around it, inside the dropped region
        es   = Expr(cz, edg, "x 0 > y 0 > & 255 0 ?")                          # sharp edges there
        seed = mt_hysteresis(es, cz)                                         # whole cores that touch a sharp edge
    }
    if (fgrow > 0) {
        back = seed
        for (i = 1, fgrow) { back = Expr(back.mt_expand(), bigl, "x y min") }   # grows only inside the dropped region
    } else {
        back = mt_hysteresis(seed, bigl)
    }
    return back
}

function deScratchMC(clip c, int "mindif", int "maxwidth", int "minlen", int "modeY", int "vlen", int "tol", float "frac", int "vavg", clip "fast", int "stol", \
                     int "blksize", int "pel", string "log", int "pers", int "prad", int "pvb", float "pfrac", int "pmin", int "ptol", int "show", \
                     bool "chroma", int "cb")
{
    mindif   = default(mindif, 4)
    maxwidth = default(maxwidth, 7)
    minlen   = default(minlen, 100)
    modeY    = default(modeY, 3)                # 1 dark, 2 bright, 3 both
    vlen     = default(vlen, 41)
    tol      = default(tol, 2)                  # horizontal tolerance (px) for a misplaced real line
    frac     = default(frac, 0.5)               # the original must stand out by frac * correction
    vavg     = default(vavg, 9)                 # rows averaged for the evidence (grain down, a vertical scratch stays)
    stol     = default(stol, 2)                 # fast frames: horizontal tolerance (px) of the static test
    # persistent film-fixed lines (log = Deshaker pass-1 log of the clip): a candidate that stays at the same place on the film
    # (film weave from DePanEstimate on the full-height line pattern) in >= pers of the frames n-prad..n+prad, and is not at
    # the scene position there (DePan with the log), is a scratch; one frame with the line at the scene position only vetoes
    pers     = default(pers, 3)
    prad     = default(prad, 3)
    pvb      = default(pvb, 41)                 # rows averaged for the line strength of the test
    pfrac    = default(pfrac, 0.5)              # the neighbour's line must have >= pfrac of the candidate's strength
    pmin     = default(pmin, 2)                 # minimum candidate strength (1/4 grey levels after the pvb-row average)
    ptol     = default(ptol, 2)                 # horizontal tolerance (px) at the scene position (film position: 1 px)
    blksize  = default(blksize, 16)
    pel      = default(pel, 2)
    show     = default(show, 0)
    chroma   = default(chroma, false)          # YV24: the line's chroma profile is removed where the luma is corrected (+1 px); false = kept
    cb       = default(cb, 21)                 #   ... profile averaged over cb rows (see scratchChromaPlane)
    Assert(c.BitsPerComponent == 8 && (c.IsY || (c.Is444 && !c.IsRGB)), "deScratchMC: input must be 8-bit Y8 or YV24")

    y = c.ExtractY
    d = y.ConvertToYV24.DeScratch(mindif = mindif, maxwidth = maxwidth, minlen = minlen, maxlen = 4096, \
                                  maxangle = 5, modeY = modeY, modeU = 0, modeV = 0).ExtractY

    ds = d.RemoveGrain(4)                       # vectors from the descratched frames: a scratch does not pull them to 0
    sa = ds.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1)
    bv = sa.MAnalyse(isb = true,  delta = 1, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
    fv = sa.MAnalyse(isb = false, delta = 1, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
    sr = y.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1, levels = 1)
    bc = y.MCompensate(sr, bv, thSCD1 = 10000, thSCD2 = 255)
    fc = y.MCompensate(sr, fv, thSCD1 = 10000, thSCD2 = 255)
    n = y.FrameCount
    if (n >= 3) {
        # clip edges (see spotRemoveMC): frame 0 is checked against frames 1 and 2, the last one against the two before it
        b2 = sa.MAnalyse(isb = true,  delta = 2, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
        f2 = sa.MAnalyse(isb = false, delta = 2, blksize = blksize, overlap = blksize / 2, search = 3, truemotion = true)
        fc = y.MCompensate(sr, b2, thSCD1 = 10000, thSCD2 = 255).Trim(0, -1) + fc.Trim(1, 0)
        bc = bc.Trim(0, -(n - 1)) + y.MCompensate(sr, f2, thSCD1 = 10000, thSCD2 = 255).Trim(n - 1, -1)
        ok = edgeValid(y, sa, bv, b2, fv, f2, pel)
        bc = mt_merge(y, bc, ok, luma = true)
        fc = mt_merge(y, fc, ok, luma = true)
    }

    # evidence on vertically smoothed values (a scratch is vertical, grain is not): the original must stand out
    # from both compensated neighbours in the direction of the correction, by at least half of it
    k9 = ""
    for (i = 1, vavg) { k9 = k9 + "1 " }
    ov = y.mt_convolution(horizontal = "1", vertical = k9)
    dv = d.mt_convolution(horizontal = "1", vertical = k9)
    bv9 = bc.mt_convolution(horizontal = "1", vertical = k9)
    fv9 = fc.mt_convolution(horizontal = "1", vertical = k9)
    cm   = Expr(y, d, "x y = 0 255 ?")
    # beyond the darkest / brightest value of each neighbour within +-2 px horizontally (a real thin line that the
    # compensation misplaced by a pixel or two is still found there), by at least half of the correction
    bmin = bv9
    bmax = bv9
    fmin = fv9
    fmax = fv9
    for (i = 1, tol) {
        bmin = bmin.mt_inpand(mode = "horizontal")
        bmax = bmax.mt_expand(mode = "horizontal")
        fmin = fmin.mt_inpand(mode = "horizontal")
        fmax = fmax.mt_expand(mode = "horizontal")
    }
    vote = Expr(ov, dv, bmin, bmax, fmin, fmax, cm, string(frac) + " F^ d 0 = 0 x y - S^ S abs 1 < 0 S 0 > x a - S F * > x c - S F * > & " + \
                "z x - S F * -1 * > b x - S F * -1 * > & ? 255 0 ? ? ?")
    kb  = "1 1 1 1 0 0 0 0 0 0 0 0 0 1 1 1 1"   # line strength: pixel - mean of the pixels 5..8 px left and right
    pv  = Expr(y, "0")
    if (defined(log) && pers > 0) {
        lsy = Expr(y, y.mt_convolution(horizontal = kb, vertical = "1"), "x y -", format = "Y32")
        kp  = ""
        for (i = 1, pvb) { kp = kp + "1 " }
        lv  = Expr(lsy.mt_convolution(horizontal = "1", vertical = kp), "x 4 * 128 +", format = "Y8")
        pol = Expr(d, y, "x y > 255 0 ?")                       # 255: dark line (DeScratch brightens it)
        # film weave: shift of the line pattern averaged over all rows (scratches run the full height, the scene rarely does)
        pw  = y.Width <= 2048 ? 2048 : 4096
        pat = Expr(y, y.mt_convolution(horizontal = kb, vertical = "1"), "x y - 4 * 128 +").BilinearResize(y.Width, 1).PointResize(y.Width, 64)
        pat = pat.AddBorders((pw - y.Width) / 2, 0, pw - y.Width - (pw - y.Width) / 2, 0, color_yuv = $808080)
        wd  = pat.DePanEstimate(range = 1, trust = 0, winx = pw, winy = 64, dxmax = 16, dymax = 0, zoommax = 1)
        pre = string(pfrac) + " Q^ y 0 > 128 x - x 128 - ? L^ y 0 > 128 z - a 128 - ? F^ y 0 > 128 b - c 128 - ? G^ L Q * T^ "
        pex = "L " + string(pmin) + " < 0 F T >= G T < & 1 G T >= F T < & 16 0 ? ? ?"
        sv  = Expr(y, "0")
        for (k = -prad, prad) {
            if (k != 0) {
                lf  = lv.DePan(wd, offset = k, mirror = 15)
                ls2 = lv.DePan(lv, offset = k, inputlog = log, mirror = 15)
                smn = ls2
                smx = ls2
                for (i = 1, ptol) {
                    smn = smn.mt_inpand(mode = "horizontal")
                    smx = smx.mt_expand(mode = "horizontal")
                }
                vk  = Expr(lv, pol, lf.mt_inpand(mode = "horizontal"), lf.mt_expand(mode = "horizontal"), smn, smx, pre + pex)
                sv  = Expr(sv, vk, "x y +")
            }
        }
        # scratch votes = sv % 16, scene votes = sv / 16
        pv  = Expr(sv, cm, "y 0 > x 16 < & x " + string(pers) + " >= & 255 0 ?")
        vote = Expr(vote, pv, "x y max")
    }
    if (defined(fast)) {
        # fast camera motion (fast: Y 255 per frame, e.g. fastMask_vNNN from a Deshaker log): scene content cannot stay
        # at the same place, so a line present at the same raw position (+-stol) in both unshifted neighbours is on the film.
        # line strength = pixel - mean of the pixels 5..8 px left and right, averaged over vavg rows (128 = none)
        ls  = Expr(y, y.mt_convolution(horizontal = kb, vertical = "1"), "x y - 128 +").mt_convolution(horizontal = "1", vertical = k9)
        lp  = ls.Trim(2, -1) + ls.Trim(0, -(n - 1))             # frame n: line strength of frame n-1 (frame 0: of frame 2)
        lnx = ls.Trim(1, 0) + ls.Trim(n - 3, -1)                # frame n: line strength of frame n+1 (last frame: of n-3)
        pmin = lp
        pmax = lp
        nmin = lnx
        nmax = lnx
        for (i = 1, stol) {
            pmin = pmin.mt_inpand(mode = "horizontal")
            pmax = pmax.mt_expand(mode = "horizontal")
            nmin = nmin.mt_inpand(mode = "horizontal")
            nmax = nmax.mt_expand(mode = "horizontal")
        }
        # periodic structure (tile grid, fence) can line up with itself after the shift: skip where candidates cover
        # more than 30 % of the columns within +-24 px (one or two scratches cover at most ~15-28 %)
        kd  = ""
        for (i = 1, 49) { kd = kd + "1 " }
        dens = cm.mt_convolution(horizontal = kd, vertical = k9)
        fast = Expr(fast, dens, "y 77 > 0 x ?")
        st = Expr(ov, dv, pmin, pmax, nmin, nmax, cm, fast, string(frac) + " F^ d 0 = e 128 < | 0 x y - S^ S abs 1 < 0 " + \
                  "S 0 > a 128 - S F * > c 128 - S F * > & z 128 - S F * < b 128 - S F * < & ? 255 0 ? ? ?")
        vote = Expr(vote, st, "x y max")
    }
    kv = ""
    for (i = 1, vlen) { kv = kv + "1 " }
    av  = vote.mt_convolution(horizontal = "1", vertical = kv)
    ac  = cm.mt_convolution(horizontal = "1", vertical = kv)
    acc = Expr(av, ac, cm, "z 0 > y 0 > x y / 0.6 > & & 255 0 ?")
    yr  = y.mt_merge(d, acc, luma = true)
    if (chroma && !c.IsY) {
        cmk = acc.mt_expand(mode = "horizontal")
        cr  = c.mt_merge(CombinePlanes(d, scratchChromaFix(c.ExtractU, cb), scratchChromaFix(c.ExtractV, cb), planes = "YUV", \
                                       source_planes = "YYY", pixel_type = "YUV444P8"), \
                         CombinePlanes(acc, cmk, cmk, planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8"), luma = false)
    }

    return show == 3 ? CombinePlanes(y, Expr(acc, cm, pv, "x 0 > z 0 > 30 70 ? z 0 > 200 y 0 > 200 128 ? ? ?"), \
                                        Expr(acc, cm, pv, "x 0 > z 0 > 160 70 ? z 0 > 200 y 0 > 90 128 ? ? ?"), \
                                     planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8") : \
           show == 1 ? Expr(acc, cm, "x 0 > 255 y 0 > 128 0 ? ?") : \
           show == 2 ? CombinePlanes(y, Expr(acc, cm, "x 0 > 70 y 0 > 200 128 ? ?"), Expr(acc, cm, "x 0 > 70 y 0 > 90 128 ? ?"), \
                                     planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8") : \
           (c.IsY ? yr : chroma ? cr : CombinePlanes(yr, c, c, planes = "YUV", source_planes = "YUV", pixel_type = "YUV444P8")).propCopy(c)
}

# deScratchFilm: removes long vertical lines that stay at the same place on the film while the scene moves under them
# (persistent scratches, which deScratchMC keeps because they are also in the neighbours). Raw clip (before Deshaker), 8-bit
# Y8 / YV24; log = the Deshaker pass-1 log of the clip (scene motion).
# - line strength L = pixel - mean of the pixels 5..8 px left and right, averaged over vb rows; candidates |L| >= thr
# - film weave: DePanEstimate on the line pattern averaged over all rows (scratches run the full height); neighbours
#   n-rad..n+rad are aligned twice: to the film (weave) and to the scene (DePan with the log)
# - per neighbour: scratch vote = the line is at the film position (+-1 px, >= frac of the strength) but not at the scene
#   position (+-tol px); scene vote = the other way round. Accepted: >= pers scratch votes and no scene vote, for >= vfrac
#   of the candidates within vlen rows. Static shots (scene moves with the film) give no votes: nothing is changed there.
# - correction: the line's own profile (L averaged over cb rows) is subtracted (grain and texture under the line stay)
# show: 1 = accepted mask (255) / candidates (128); 3 = corrected pixels green; 2 = overlay (green = corrected, yellow = voted but dropped by the
#       vertical vote, blue = candidates with scene votes, grey = other candidates)
function deScratchFilm(clip c, string log, int "rad", int "pers", int "vb", int "cb", float "frac", float "thr", int "tol", \
                       int "vlen", float "vfrac", int "grow", float "asym", int "prop", int "show", bool "chroma")
{
    rad   = default(rad, 3)
    pers  = default(pers, 3)
    vb    = default(vb, 41)
    cb    = default(cb, 21)
    frac  = default(frac, 0.5)
    thr   = default(thr, 1.5)
    tol   = default(tol, 2)
    vlen  = default(vlen, 61)
    vfrac = default(vfrac, 0.6)
    grow  = default(grow, 1)
    asym  = default(asym, 0.5)                  # a line, not an edge: |right - left reference| / 2 <= asym * |L| + 0.5
    prop  = default(prop, 0)                    # passes of temporal propagation: a candidate without scene votes is also
                                                # accepted where a neighbour (n+-rad, film-aligned) accepted a line (slow frames)
    show  = default(show, 0)
    chroma = default(chroma, false)             # YV24: the line's chroma profile is removed under the same mask (cb rows); false = kept
    Assert(c.BitsPerComponent == 8 && (c.IsY || (c.Is444 && !c.IsRGB)), "deScratchFilm: input must be 8-bit Y8 or YV24")

    y   = c.ExtractY
    kb  = "1 1 1 1 0 0 0 0 0 0 0 0 0 1 1 1 1"
    ml  = y.mt_convolution(horizontal = "1 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0", vertical = "1")
    mr  = y.mt_convolution(horizontal = "0 0 0 0 0 0 0 0 0 0 0 0 0 1 1 1 1", vertical = "1")
    lsy = Expr(y, ml, mr, "x y z + 2 / -", format = "Y32")
    kv  = ""
    for (i = 1, vb) { kv = kv + "1 " }
    lv  = Expr(lsy.mt_convolution(horizontal = "1", vertical = kv), "x 4 * 128 +", format = "Y8")
    asv = Expr(ml, mr, "y x - 2 /", format = "Y32").mt_convolution(horizontal = "1", vertical = kv)
    cnd = Expr(lv, asv, "x 128 - abs 4 / A^ A " + string(thr) + " >= y abs A " + string(asym) + " * 0.5 + <= & 255 0 ?")
    pol = Expr(lv, "x 128 < 255 0 ?")
    pw  = y.Width <= 2048 ? 2048 : 4096
    pat = Expr(y, y.mt_convolution(horizontal = kb, vertical = "1"), "x y - 4 * 128 +").BilinearResize(y.Width, 1).PointResize(y.Width, 64)
    pat = pat.AddBorders((pw - y.Width) / 2, 0, pw - y.Width - (pw - y.Width) / 2, 0, color_yuv = $808080)
    wd  = pat.DePanEstimate(range = 1, trust = 0, winx = pw, winy = 64, dxmax = 16, dymax = 0, zoommax = 1)
    pre = string(frac) + " Q^ y 0 > 128 x - x 128 - ? L^ y 0 > 128 z - a 128 - ? F^ y 0 > 128 b - c 128 - ? G^ L Q * T^ "
    pex = "F T >= G T < & 1 G T >= F T < & 16 0 ? ?"
    sv  = Expr(y, "0")
    for (k = -rad, rad) {
        if (k != 0) {
            lf  = lv.DePan(wd, offset = k, mirror = 15)
            ls2 = lv.DePan(lv, offset = k, inputlog = log, mirror = 15)
            smn = ls2
            smx = ls2
            for (i = 1, tol) {
                smn = smn.mt_inpand(mode = "horizontal")
                smx = smx.mt_expand(mode = "horizontal")
            }
            vk  = Expr(lv, pol, lf.mt_inpand(mode = "horizontal"), lf.mt_expand(mode = "horizontal"), smn, smx, pre + pex)
            sv  = Expr(sv, vk, "x y +")
        }
    }
    pv  = Expr(sv, cnd, "y 0 > x 16 < & x " + string(pers) + " >= & 255 0 ?")
    kl  = ""
    for (i = 1, vlen) { kl = kl + "1 " }
    av  = pv.mt_convolution(horizontal = "1", vertical = kl)
    ac  = cnd.mt_convolution(horizontal = "1", vertical = kl)
    acc = Expr(av, ac, pv, "z 0 > y 0 > x y / " + string(vfrac) + " > & & 255 0 ?")
    for (j = 1, prop) {
        an  = Expr(acc, "0")
        for (k = -rad, rad) {
            if (k != 0) { an = Expr(an, acc.DePan(wd, offset = k, mirror = 0), "x y max") }
        }
        an  = an.mt_expand(mode = "horizontal")
        pv  = Expr(pv, cnd, sv, an, "x 0 > 255 y 0 > z 16 < & a 128 > & 255 0 ? ?")
        av  = pv.mt_convolution(horizontal = "1", vertical = kl)
        acc = Expr(av, ac, pv, "z 0 > y 0 > x y / " + string(vfrac) + " > & & 255 0 ?")
    }
    msk = acc
    for (i = 1, grow) { msk = msk.mt_expand(mode = "horizontal") }
    kc  = ""
    for (i = 1, cb) { kc = kc + "1 " }
    yc  = Expr(y, lsy.mt_convolution(horizontal = "1", vertical = kc), "x y -", format = "Y8")
    yr  = y.mt_merge(yc, msk, luma = true)
    if (chroma && !c.IsY) {
        # one merge of all three planes: msk is requested once per frame, as for the luma alone (DePanEstimate's weave data in
        # msk gave other values when two instances in one script were requested in an irregular pattern, 2026-12-21 test)
        cr  = c.mt_merge(CombinePlanes(yc, scratchChromaFix(c.ExtractU, cb), scratchChromaFix(c.ExtractV, cb), planes = "YUV", \
                                       source_planes = "YYY", pixel_type = "YUV444P8"), msk.ConvertToYV24(), luma = true)
    }

    return show == 1 ? Expr(msk, cnd, "x 0 > 255 y 0 > 128 0 ? ?") : \
           show == 3 ? CombinePlanes(y, Expr(msk, "x 0 > 40 128 ?"), Expr(msk, "x 0 > 40 128 ?"), planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8") : \
           show == 2 ? CombinePlanes(y, Expr(msk, pv, sv, cnd, "x 0 > 70 y 0 > 30 a 0 > z 16 >= & 200 a 0 > 150 128 ? ? ? ?"), \
                                        Expr(msk, pv, sv, cnd, "x 0 > 70 y 0 > 160 a 0 > z 16 >= & 90 a 0 > 120 128 ? ? ? ?"), \
                                     planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8") : \
           (c.IsY ? yr : chroma ? cr : CombinePlanes(yr, c, c, planes = "YUV", source_planes = "YUV", pixel_type = "YUV444P8")).propCopy(c)
}

# spotRemoveMC, clip edges: compensation with the thSAD fallback (blocks matching worse than edsad keep the frame's own
# content), inside the mask inner (255) without it
function spotEdgeMC(clip p, clip s, clip vec, int edsad, clip "inner")
{
    g = p.MCompensate(s, vec, thSAD = edsad, thSCD1 = 10000, thSCD2 = 255)
    return Defined(inner) ? mt_merge(g, p.MCompensate(s, vec, thSCD1 = 10000, thSCD2 = 255), inner, luma = true) : g
}

# spotRemoveMC, edlev: reference r on the first and last frame plus the local mean of (frame fd - reference rd) on the detection
# copies, clipped to +-24 so dust weighs little; the other frames unchanged
function spotEdgeLevel(clip f, clip r, clip fd, clip rd, int win)
{
    n  = r.FrameCount
    w  = f.Width
    h  = f.Height
    d  = Expr(fd, rd, "x y - -24 max 24 min 128 +")
    m  = d.BilinearResize(max(4, (w / win / 4) * 4), max(4, (h / win / 4) * 4)).BicubicResize(w, h)
    rl = Expr(r, m, "x y 128 - + 0 max 255 min")
    return rl.Trim(0, -1) + r.Trim(1, -(n - 2)) + rl.Trim(n - 1, -1)
}

# spotRemoveMC, chroma = true: one chroma plane (U or V of a YV24 clip, as Y8) as the mean of the previous and next frame,
# compensated with the luma vectors; at the clip edges (edges = n >= 3) the same delta-2 references, thSAD fallback and
# border check as the luma
function spotMCPlane(clip p, clip bv, clip fv, clip b2, clip f2, clip ok, int pel, int edsad, bool edges, clip "inner")
{
    n  = p.FrameCount
    sp = p.MSuper(pel = pel, hpad = 16, vpad = 16, sharp = 1, levels = 1)
    bc = p.MCompensate(sp, bv, thSCD1 = 10000, thSCD2 = 255)
    fc = p.MCompensate(sp, fv, thSCD1 = 10000, thSCD2 = 255)
    if (edges) {
        fc = spotEdgeMC(p, sp, b2, edsad, inner).Trim(0, -1) + fc.Trim(1, 0)
        bc = spotEdgeMC(p, sp, bv, edsad, inner).Trim(0, -1) + bc.Trim(1, 0)
        bc = bc.Trim(0, -(n - 1)) + spotEdgeMC(p, sp, f2, edsad, inner).Trim(n - 1, -1)
        fc = fc.Trim(0, -(n - 1)) + spotEdgeMC(p, sp, fv, edsad, inner).Trim(n - 1, -1)
        bc = mt_merge(p, bc, ok, luma = true)
        fc = mt_merge(p, fc, ok, luma = true)
    }
    return Expr(bc, fc, "x y + 2 /")
}

# deScratchMC / deScratchFilm, chroma = true: one chroma plane with vertical lines' chroma removed (the caller merges it under
# its mask), the way deScratchFilm corrects the luma: the line profile = deviation from the mean of two 4-px reference bands
# 5-8 px left and right, averaged over cb rows, is subtracted (the texture along the line stays)
function scratchChromaFix(clip p, int cb)
{
    ml = p.mt_convolution(horizontal = "1 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0", vertical = "1")
    mr = p.mt_convolution(horizontal = "0 0 0 0 0 0 0 0 0 0 0 0 0 1 1 1 1", vertical = "1")
    ls = Expr(p, ml, mr, "x y z + 2 / -", format = "Y32")
    kc = ""
    for (i = 1, cb) { kc = kc + "1 " }
    return Expr(p, ls.mt_convolution(horizontal = "1", vertical = kc), "x y -", format = "Y8")
}

# Keep the input src (the clip before a dust or scratch filter) instead of the filtered clip c inside a rectangle on frames f0 .. f1
# (x0, y0 included, x1, y1 excluded; the clip's own geometry, for part 2 the deshaked one). For details that the filters take for
# dirt: 257-288 v280 coat buttons, v274 and 097-128 v100 ski poles (2026-12-28, tests\2026-12-27-v274-poles,
# tests\2026-12-28-v280-buttons). Hard edge: src and c differ only on the repaired pixels.
function spotKeepRect(clip c, clip src, int f0, int f1, int x0, int y0, int x1, int y1)
{
    n  = c.FrameCount
    Assert(f0 >= 0 && f1 >= f0 && f1 < n && src.FrameCount == n, "spotKeepRect: frames " + String(f0) + " .. " + String(f1))
    ex = "sx " + String(x0) + " >= sx " + String(x1) + " < and sy " + String(y0) + " >= and sy " + String(y1) + " < and y x ?"
    w  = Expr(c.Trim(f0, -(f1 - f0 + 1)), src.Trim(f0, -(f1 - f0 + 1)), ex)
    w  = f0 > 0 ? c.Trim(0, -f0) + w : w
    return f1 < n - 1 ? w + c.Trim(f1 + 1, 0) : w
}
