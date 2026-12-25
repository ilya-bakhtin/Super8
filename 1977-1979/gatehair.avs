# Gate-hair removal (2026-12-25; developed in tests\2026-12-24-v33-knot on the NAS, NOTES.md there): a hair or knot in the camera
# gate, top-left in 033-064 v33-v41. deHairGate works on the raw clip (before Deshaker), Y8 luma; log = the clip's pass-1 log.
# gateHair (at the end) is the call for a batch master block. Needs masktools2, RgTools, DePan.
# The hair stays at one place in the gate while the scene moves under it (hand-held jitter, pan).
#   candidates: thin dark structures of the current frame (black top-hat, closing radius n), grown by reach, that are also thin dark
#           structures of the raw temporal mean over +-tr frames (gate-static), grown by greach. Scene lines that move in the gate (a tree
#           branch) are smeared in that mean and drop out; a larger tr protects them better, a smaller one follows a fluttering hair.
#   aligned neighbours a_k: frame n+k moved onto frame n's scene with DePan and the log; valid_k = inside the frame
#   detect: hair(n) = candidate and (a_k (blurred) - frame n (blurred) > thr in at least frac of the valid a_k, k = +-1..Kd;
#           frac <= 0: in the brightest one),
#           hysteresis thr_lo, grown by
#           grow. A larger Kd finds hair where the camera hardly moves, but also nearby scene lines that the global motion misaligns.
#   knot (optional, frames 0..klast (-1 = all), rectangle bx,by,bw,bh in region coordinates): thick dark blobs there (darker by bthr than the closing of radius
#           brad, after an opening of radius bopen that drops thin lines) that are also dark in the raw mean over +-tr (gate-static: a
#           moving branch is not), extended to connected pixels darker by bthr_lo that are brighter in the aligned neighbours (thin tail); filled spatially (multi-scale normalized fill + the grain of
#           the rows gk px below), no neighbours
#   smask:  optional static mask (region size, 255 = always replaced); detect = false: only smask (and the knot). senv > 0: also the
#           frame's thin dark structures (top-hat > sth) within smask grown by senv (the hair moves with the film's weave).
#           soff: smask (frame 0) moved per frame by "dx,dy dx,dy ..." (the hair's position, measured by
#           tests\2026-12-24-v33-knot\track\match4.py). smask may be taller
#           than the region: its bottom rh rows are the region, the rows above come into view when it moves down
#   fill:   per pixel the nearest a_k, k = +-1..Kf (order -1, +1, -2, ...), that is valid there, whose own mask (aligned along) does not
#           cover it and that is not darker than the brightest aligned neighbour (+-Kd; knot: or the spatial fill) by more than guard
#           (brighter by guard_hi),
#           whose local brightness correction is below cmax; brightness-matched locally. Where none: the
#           spatial fill plus the grain of the rows gy px below.
# show: 1 mask (knot 128), 2 source map (255 = spatial, else 6 * |k|), 4 = StackVertical(result region, mask)
# morphological closing with an octagon of radius n (alternating 3x3 square / diamond)
function hgClose(clip c, int n)
{
    d = c
    for (i = 1, n) { d = (i % 2 == 1) ? d.mt_expand(mode = "square") : d.mt_expand(mode = "both") }
    for (i = 1, n) { d = (i % 2 == 1) ? d.mt_inpand(mode = "square") : d.mt_inpand(mode = "both") }
    return d
}

# first / last r frames replaced by frame r / frame N-1-r (TemporalSoften repeats edge frames instead of averaging)
function hgHold(clip c, int r)
{
    n = c.frameCount
    return c.trim(r, -1).Loop(r + 1) + c.trim(r + 1, n - r - 2) + c.trim(n - r - 1, -1).Loop(r + 1)
}

# whole-clip mean, repeated (for clips too short for the sliding window)
function hgClipMean(clip c)
{
    m = c.trim(0, -1)
    for (i = 1, c.frameCount - 1) { m = Merge(m, c.trim(i, -1), 1.0 / (i + 1)) }
    return m.Loop(c.frameCount)
}

# block b pasted into c at x, y
function hgPaste(clip c, clip b, int x, int y)
{
    row = b
    row = (x > 0) ? StackHorizontal(c.crop(0, y, x, b.height), row) : row
    row = (x + b.width < c.width) ? StackHorizontal(row, c.crop(x + b.width, y, 0, b.height)) : row
    o = row
    o = (y > 0) ? StackVertical(c.crop(0, 0, 0, y), o) : o
    o = (y + b.height < c.height) ? StackVertical(o, c.crop(0, y + b.height, 0, 0)) : o
    return o
}

# soft merge mask (1 px wider, blurred edge)
function hgSoft(clip m) { return m.mt_expand(mode = "both").RemoveGrain(12).RemoveGrain(12) }

# mask grown by n px (alternating diamond / square)
function hgGrow(clip m, int n)
{
    for (i = 1, n) { m = (i % 2 == 1) ? m.mt_expand(mode = "both") : m.mt_expand(mode = "square") }
    return m
}

function hgAlign(clip c, clip y, int k, string log) { return c.DePan(y, offset = k, inputlog = log, mirror = 0, blur = 0) }

function hgOpen(clip m, int n)
{
    for (i = 1, n) { m = (i % 2 == 1) ? m.mt_inpand(mode = "both") : m.mt_inpand(mode = "square") }
    for (i = 1, n) { m = (i % 2 == 1) ? m.mt_expand(mode = "both") : m.mt_expand(mode = "square") }
    return m
}

# smooth spatial fill of the pixels under m (255): push-pull pyramid of the unmasked pixels (halving down to ~4 rows, then back up;
# each level keeps its own normalized mean where it has enough weight, else the coarser level's)
function hgPP(clip n, clip w)
{
    if (n.width <= 8 || n.height <= 4) {
        nn = n.BilinearResize(1, 1).PointResize(n.width, n.height)
        ww = w.BilinearResize(1, 1).PointResize(n.width, n.height)
        f0 = Expr(nn, ww, "y 0.000001 > x y / 128 ?")
        return Expr(n, w, f0, "y 0.001 > x y / z ? F^ y 4 * 1 min A^ F A * z 1 A - * +")
    }
    fc = hgPP(n.BilinearResize((n.width + 1) / 2, (n.height + 1) / 2), w.BilinearResize((n.width + 1) / 2, (n.height + 1) / 2))
    fc = fc.BilinearResize(n.width, n.height)
    return Expr(n, w, fc, "y 0.001 > x y / z ? F^ y 4 * 1 min A^ F A * z 1 A - * +")
}

function hgFill(clip reg, clip m)
{
    w0 = Expr(m, "255 x - 255 /", format = "Y32")
    n0 = Expr(reg, w0, "x y *", format = "Y32")
    return mt_merge(reg, Expr(hgPP(n0, w0), "x", format = "Y8"), m)
}

# grain (high-pass) of the clean pixels dy rows below (dy > 0) or above (dy < 0); 128 where those are masked or outside
function hgShift(clip c, int dy)
{
    return (dy > 0) ? c.Crop(0, dy, 0, 0).AddBorders(0, 0, 0, dy, color_yuv = $808080) : c.Crop(0, 0, 0, c.height + dy).AddBorders(0, -dy, 0, 0, color_yuv = $808080)
}

# m moved by (dx, dy) px, black where it comes in
function hgMove(clip m, int dx, int dy)
{
    m = (dx > 0) ? m.Crop(0, 0, m.width - dx, 0).AddBorders(dx, 0, 0, 0, color_yuv = $000000) : \
        (dx < 0) ? m.Crop(-dx, 0, 0, 0).AddBorders(0, 0, -dx, 0, color_yuv = $000000) : m
    m = (dy > 0) ? m.Crop(0, 0, 0, m.height - dy).AddBorders(0, dy, 0, 0, color_yuv = $000000) : \
        (dy < 0) ? m.Crop(0, -dy, 0, 0).AddBorders(0, 0, 0, -dy, color_yuv = $000000) : m
    return m
}

# frame 0 of m moved per frame: offs = "dx,dy dx,dy ..." (one pair per frame)
function hgTrack(clip m, string offs)
{
    m1  = m.Trim(0, -1)
    s   = offs + " "
    out = m1.Trim(0, -1)
    i   = 0
    while (StrLen(s) > 1) {
        sp = FindStr(s, " ")
        pr = LeftStr(s, sp - 1)
        s  = MidStr(s, sp + 1)
        if (StrLen(pr) > 0) {
            cm  = FindStr(pr, ",")
            one = m1.hgMove(Int(Value(LeftStr(pr, cm - 1))), Int(Value(MidStr(pr, cm + 1))))
            out = (i == 0) ? one : out + one
            i   = i + 1
        }
    }
    Assert(i == m.frameCount, "hgTrack: " + String(i) + " offsets for " + String(m.frameCount) + " frames")
    return out
}

# one neighbour k: where it qualifies, out = the aligned neighbour plus a local brightness correction (float, 1/16 scale);
# returns StackVertical(out, source map)
function hgStep(clip y, clip one, clip amf, clip reg, clip am, clip bl, clip sfb, clip os, int k, string log, int rx, int ry, int rw, int rh, \
                float guard, float guard_hi, float guard_k, float cmax, bool knot_only)
{
    out = os.Crop(0, 0, 0, rh)
    src = os.Crop(0, rh, 0, 0)
    ak  = y.hgAlign(y, k, log).Crop(rx, ry, rw, rh)
    akb = ak.RemoveGrain(12).RemoveGrain(12)
    vk  = one.hgAlign(y, k, log).Crop(rx, ry, rw, rh)
    mk  = amf.hgAlign(y, k, log).Crop(rx, ry, rw, rh).mt_expand(mode = "both")
    wo  = Expr(vk, mk, am, "x 250 > y 16 < & z 16 < & 255 0 ?")
    nc  = Expr(reg, wo, "y 128 > x 0 ?", format = "Y32").BilinearResize(rw / 16, rh / 16).BicubicResize(rw, rh)
    nn  = Expr(ak, wo, "y 128 > x 0 ?", format = "Y32").BilinearResize(rw / 16, rh / 16).BicubicResize(rw, rh)
    nw  = Expr(wo, "x 255 /", format = "Y32").BilinearResize(rw / 16, rh / 16).BicubicResize(rw, rh)
    cor = Expr(nc, nn, nw, "z 0.03 > x y - z / 0 ? 128 +", format = "Y8")
    akc = Expr(ak, cor, "x y 128 - +")
    ok  = Expr(vk, mk, akb, cor, sfb, bl, "x 250 > y 16 < & z a + 128 - b c 16 > " + String(guard_k) + " " + String(guard) + " ? - >= & " \
               + "z a + 128 - b " + String(guard_hi) + " + <= & a 128 - abs " + String(cmax) + " < & " + (knot_only ? "c 16 > & " : "") + "255 0 ?")
    out = Expr(out, akc, ok, "z 128 > y x ?")
    src = Expr(src, ok, "y 128 > " + String(6 * Abs(k)) + " x ?")
    return StackVertical(out, src)
}

function deHairGate(clip y, string log, int rx, int ry, int rw, int rh, int "Kd", int "Kf", int "Kl", int "Ks", int "n", int "reach", \
                     int "tr", int "greach", float "thr", float "thr_lo", int "grow", float "guard", float "guard_hi", float "guard_k", \
                     float "cmax", int "gy", int "gk", int "bx", int "by", int "bw", int "bh", float "bthr", int "brad", int "bopen", \
                     clip "smask", float "sthr", bool "detect", bool "cstatic", int "ereach", float "bthr_lo", int "pen", int "klast", float "gclip", int "trc", float "frac", int "senv", float "sth", string "soff", int "show")
{
    Kd     = default(Kd, 6)
    Kf     = default(Kf, 12)
    Kl     = default(Kl, 0)
    Ks     = default(Ks, 3)
    n      = default(n, 6)
    reach  = default(reach, 3)
    tr     = default(tr, 4)
    greach = default(greach, 8)
    thr    = default(thr, 8.0)
    thr_lo = default(thr_lo, 4.0)
    grow   = default(grow, 2)
    guard  = default(guard, 12.0)
    guard_hi = default(guard_hi, 30.0)
    guard_k  = default(guard_k, guard)
    cmax   = default(cmax, 20.0)
    gy     = default(gy, 24)
    gk     = default(gk, 80)
    bw     = default(bw, 0)
    bthr   = default(bthr, 25.0)
    brad   = default(brad, 60)
    bopen  = default(bopen, 10)
    sthr   = default(sthr, 8.0)
    detect = default(detect, true)
    cstatic = default(cstatic, false)
    ereach = default(ereach, 12)
    bthr_lo = default(bthr_lo, 10.0)
    pen    = default(pen, 3)
    klast  = default(klast, -1)
    gclip  = default(gclip, 10.0)
    trc    = default(trc, tr)
    frac   = default(frac, 0.0)
    senv   = default(senv, 0)
    sth    = default(sth, 6.0)
    soff   = default(soff, "")
    show   = default(show, 0)

    reg  = y.Crop(rx, ry, rw, rh)
    pre  = reg.RemoveGrain(4)
    th   = mt_lutxy(pre.hgClose(n), pre, "x y -").RemoveGrain(12)
    cand = mt_hysteresis(th.mt_binarize(6), th.mt_binarize(3)).hgGrow(reach)
    gm   = y.TemporalSoften(tr, 255, 0, 0, 2)
    gm   = (y.frameCount > 2 * tr + 2) ? gm.hgHold(tr) : y.hgClipMean
    gm   = gm.Crop(rx, ry, rw, rh).RemoveGrain(4)
    gth  = mt_lutxy(gm.hgClose(n), gm, "x y -").RemoveGrain(12)
    gb   = mt_hysteresis(gth.mt_binarize(6), gth.mt_binarize(3)).hgGrow(greach)
    cand = mt_logic(cand, gb, "and")

    yb   = y.RemoveGrain(12).RemoveGrain(12)
    one  = y.mt_lut("255")
    cur  = yb.Crop(rx, ry, rw, rh)
    mx   = cur
    zero = reg.mt_lut("0")
    nv   = zero
    nhi  = zero
    nlo  = zero
    for (k = -Kd, Kd) {
        if (k != 0) {
            ak  = yb.hgAlign(y, k, log).Crop(rx, ry, rw, rh)
            vk  = one.hgAlign(y, k, log).Crop(rx, ry, rw, rh)
            mx  = Expr(mx, ak, vk, "z 250 > y x max x ?")
            nv  = Expr(nv, vk, "y 250 > x 1 + x ?")
            nhi = Expr(nhi, ak, vk, cur, "z 250 > y a - " + String(thr) + " > & x 1 + x ?")
            nlo = Expr(nlo, ak, vk, cur, "z 250 > y a - " + String(thr_lo) + " > & x 1 + x ?")
        }
    }
    d    = Expr(mx, cur, "x y -")
    # hair: brighter in at least frac of the valid aligned neighbours (a gate hair moves away in most of them; a scene line misplaced
    # by parallax only in a few, so the brightest neighbour alone would take it)
    # (frac <= 0: the brightest valid neighbour alone)
    hi   = frac > 0 ? Expr(nhi, nv, "x 2 >= x y " + String(frac) + " * >= & 255 0 ?") : d.mt_binarize(Round(thr))
    lo   = frac > 0 ? Expr(nlo, nv, "x 2 >= x y " + String(frac) + " * >= & 255 0 ?") : d.mt_binarize(Round(thr_lo))
    hi   = mt_logic(hi, cand, "and")
    lo   = mt_logic(lo, cand, "and")
    hm   = mt_hysteresis(hi, lo).hgGrow(grow)
    hm   = detect ? hm : reg.mt_lut("0")
    # static mask: only where the hair is there in this frame (mean of the mask darker than the ring 4..12 px around it by sthr, ~32 px means);
    # sthr <= 0: always
    smask = (defined(smask) && soff != "") ? smask.hgTrack(soff) : smask
    smask = (defined(smask) && smask.height > rh) ? smask.Crop(0, smask.height - rh, 0, 0) : smask     # extended template: rows above the region
    if (defined(smask)) {
        r32  = Expr(cur, "x", format = "Y32")
        c32  = Expr(smask, "x 128 > 1 0 ?", format = "Y32")
        g32  = Expr(smask.hgGrow(12), smask.hgGrow(4), "x 128 > y 128 <= & 1 0 ?", format = "Y32")
        cs   = Expr(r32, c32, "x y *").BilinearResize(rw / 16, rh / 16).BilinearResize(rw, rh)
        cn   = c32.BilinearResize(rw / 16, rh / 16).BilinearResize(rw, rh)
        gs   = Expr(r32, g32, "x y *").BilinearResize(rw / 16, rh / 16).BilinearResize(rw, rh)
        gn   = g32.BilinearResize(rw / 16, rh / 16).BilinearResize(rw, rh)
        pres = Expr(cs, cn, gs, gn, smask, "y 0.01 > a 0.01 > & z a / x y / - " + String(sthr) + " > & b 128 > & 255 0 ?", format = "Y8")
        sp   = (sthr > 0) ? pres : smask
        # the film weaves in the scanner gate and the hair with it (v40: up to ~15 px off the mask): within smask grown by senv, also
        # the frame's own thin dark structures (black top-hat > sth, hysteresis sth / 2), grown by grow
        tk   = mt_hysteresis(th.mt_binarize(Round(sth)), th.mt_binarize(Round(sth / 2))).hgGrow(grow)
        sp   = (senv > 0) ? mt_logic(sp, mt_logic(tk, smask.hgGrow(senv), "and"), "max") : sp
        hm   = mt_logic(hm, sp, "max")
    }

    bl   = reg.mt_lut("0")
    blc  = bl
    if (bw > 0) {
        rect = BlankClip(cur, color_yuv = $000000).hgPaste(BlankClip(cur, width = bw, height = bh, color_yuv = $FFFFFF), bx, by)
        bg   = cur.BilinearResize(rw / 4, rh / 4).hgClose(Round(brad / 4.0)).BicubicResize(rw, rh)
        dk   = Expr(bg, cur, "x y - " + String(bthr) + " > 255 0 ?")
        bgm  = gm.BilinearResize(rw / 4, rh / 4).hgClose(Round(brad / 4.0)).BicubicResize(rw, rh)
        dkm  = Expr(bgm, gm, "x y - " + String(bthr * 0.6) + " > 255 0 ?")
        core = mt_logic(mt_logic(dk.hgOpen(bopen), dkm.hgOpen(bopen / 2), "and"), rect, "and")
        dlo  = Expr(bg, cur, d, "x y - " + String(bthr_lo) + " > z " + String(thr_lo) + " > & 255 0 ?")
        ext  = mt_logic(mt_logic(dlo, mt_logic(dk, dkm, "and"), "max"), rect, "and")
        bl   = mt_hysteresis(core, ext).hgGrow(grow + 2)
        bl   = (klast >= 0 && klast < y.frameCount - 1) ? bl.Trim(0, klast) + bl.mt_lut("0").Trim(klast + 1, 0) : bl
        blc  = mt_logic(mt_logic(dk, dkm, "and"), rect, "and").hgGrow(grow + 2)
        blc  = (klast >= 0 && klast < y.frameCount - 1) ? blc.Trim(0, klast) + blc.mt_lut("0").Trim(klast + 1, 0) : blc
    }
    am   = mt_logic(hm, bl, "max")                     # everything replaced

    amb  = am.hgGrow(2)
    hp   = Expr(reg, reg.RemoveGrain(12).RemoveGrain(12), amb, "z 16 > 128 x y - abs " + String(gclip) + " > 128 x y - 128 + ? ?")   # grain only: no edges
    vb   = amb.mt_lut("x 16 > 0 255 ?")
    hpy  = Expr(hp.hgShift(gy), vb.hgShift(gy), hp.hgShift(-gy), vb.hgShift(-gy), "y 128 > x a 128 > z 128 ? ?")
    hpk  = Expr(hp.hgShift(gk), vb.hgShift(gk), hp.hgShift(-gk), vb.hgShift(-gk), "y 128 > x a 128 > z 128 ? ?")
    sf   = reg.hgFill(am)
    sfb  = sf.RemoveGrain(12).RemoveGrain(12)
    out  = Expr(sf, hpy, hpk, bl, am, "b 16 > a 16 > x z 128 - + x y 128 - + ? x ?")     # spatial fill + grain (knot: from gk rows away)
    src  = reg.mt_lut("255")
    # cleanliness of the neighbours, from masks that need no aligned neighbours of their own (else every output frame would need the
    # detection of 2 Kf neighbour frames, each with its own 2 Kd neighbours): the frame's thin dark structures in the gate band of the raw
    # mean over +-trc (longer than tr: a slowly moving branch drops out),
    # the static mask and the knot core; cstatic: and a static envelope (top-hat of the clip's raw mean, grown by ereach)
    if (detect) {
        gmc  = y.TemporalSoften(trc, 255, 0, 0, 2)
        gmc  = (y.frameCount > 2 * trc + 2) ? gmc.hgHold(trc) : y.hgClipMean
        gmc  = gmc.Crop(rx, ry, rw, rh).RemoveGrain(4)
        gthc = mt_lutxy(gmc.hgClose(n), gmc, "x y -").RemoveGrain(12)
        gbc  = mt_hysteresis(gthc.mt_binarize(6), gthc.mt_binarize(3)).hgGrow(greach)
        candc = (trc == tr) ? cand : mt_logic(mt_hysteresis(th.mt_binarize(6), th.mt_binarize(3)).hgGrow(reach), gbc, "and")
    }
    cl   = detect ? candc.hgGrow(grow) : reg.mt_lut("0")
    cl   = defined(smask) ? mt_logic(cl, sp, "max") : cl
    cl   = mt_logic(cl, blc, "max")
    if (cstatic) {
        cm  = y.hgClipMean.Crop(rx, ry, rw, rh).RemoveGrain(4)
        cth = mt_lutxy(cm.hgClose(n), cm, "x y -").RemoveGrain(12)
        env = mt_hysteresis(cth.mt_binarize(6), cth.mt_binarize(3)).hgGrow(ereach)
        env = defined(smask) ? mt_logic(env, smask, "max") : env
        cl  = mt_logic(env, cl, "max")
    }
    amf  = cl.hgGrow(pen + 2).AddBorders(rx, ry, y.width - rx - rw, y.height - ry - rh, color_yuv = $000000)
    ref  = Expr(mx, sfb, bl, "z 16 > x y max x ?")     # guard reference: brightest aligned neighbour (knot: or the spatial fill)
    os   = StackVertical(out, src)
    # long range (knot pixels only), then near; the nearest neighbour that qualifies wins
    if (Kl > Kf) {
        for (j = Kl, Kf + 1, -Ks) {
            for (s = 1, -1, -2) { os = hgStep(y, one, amf, reg, am, bl, ref, os, s * j, log, rx, ry, rw, rh, guard, guard_hi, guard_k, cmax, true) }
        }
    }
    for (j = Kf, 1, -1) {
        for (s = 1, -1, -2) { os = hgStep(y, one, amf, reg, am, bl, ref, os, s * j, log, rx, ry, rw, rh, guard, guard_hi, guard_k, cmax, false) }
    }
    out   = os.Crop(0, 0, 0, rh)
    src   = os.Crop(0, rh, 0, 0)
    fixed = mt_merge(reg, out, am.hgGrow(pen).hgSoft)
    res   = (show == 1) ? Expr(hm, bl, "y 16 > 128 x ?") : (show == 2) ? Expr(src, am, "y 0 > x 0 ?") : (show == 4) ? StackVertical(fixed, Expr(hm, bl, "y 16 > 128 x ?")) : fixed
    return (show > 0) ? res : y.hgPaste(res, rx, ry)
}

# static hair mask for deHairGate's smask: white = hair, grown by 3 px, one frame per frame of c. An image taller than the region
# (hairV_ext.png) has extra rows on top that come into view when soff moves it down
function gateHairMask(clip c, string file)
{
    return ImageSource(file, end = 0).ConvertToY8(matrix = "PC.601").hgGrow(3).Loop(c.frameCount)
}

# Batch master block: c = the clip, hy = c.ExtractY().deHairGate(...). Luma replaced (chroma kept), frame props of c; last >= 0: only
# frames 0..last. hy gets its own Prefetch and the cache is raised: deScratchFilm / deScratchMC in deshake part 1 request it out of
# order (24 frames of v34: 331 s without, 157 s with both).
function gateHair(clip c, clip hy, int "last")
{
    last = default(last, -1)
    SetMemoryMax(Max(SetMemoryMax(0), 10000))
    hy = hy.Prefetch(6)
    hy = (last >= 0 && last < c.frameCount - 1) ? hy.Trim(0, last) + c.ExtractY().Trim(last + 1, 0) : hy
    return (c.IsY ? hy : CombinePlanes(hy, c, c, planes = "YUV", source_planes = "YUV", pixel_type = c.PixelType)).propCopy(c)
}
