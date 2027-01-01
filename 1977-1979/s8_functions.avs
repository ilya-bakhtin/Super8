global filter16 = true

# The batch master wraps each clip block in  if (s8_want("vNNN")) { ... }: building the deflicker chains of all clips takes
# ~2 min and ~5 GB per import (001-032). A stage script that needs a clip sets  global s8_clip = "vNNN"  before it imports
# the master: only that block is built ("" = none). Without s8_clip no block is built (colour scripts: they read an mp4),
# unless the master sets  global s8_preview = "vNNN"  (or "all") to preview with the master opened by itself; stage
# scripts that set s8_clip ignore s8_preview. Both must be global: a function does not see a script's local variables.
function s8_want(string name)
{
    return VarExist("s8_clip") ? s8_clip == name : (VarExist("s8_preview") ? (s8_preview == name || s8_preview == "all") : false)
}

function hist_levels(clip c)
{
    hist = c.histogram("levels", keepsource = false)
    return hist.addBorders(0, 0, 0, c.height - hist.height).stackHorizontal(c)
}

function color_yuv(clip c, float off_u, float off_v)
{
    return c.colorYUV(off_u = off_u, off_v = off_v)
}

function adjustBorders(clip c)
{
    ref_w = src.width
    ref_h = src.height
    ref_w = ref_w*1080/ref_h
    rem = ref_w % 16
    ref_w = (rem == 0) ? ref_w : ref_w + 16 - rem
    ref_h = 1080

    w = c.width
    h = c.height
    w = w*1080/h
    h = 1080

    c = c.height == h ? c : c.spline64Resize(w, h)

    assert(ref_w >= w, "ref_w < w")

    return ref_w == w ? c : c.addBorders(0, 0, ref_w - w, 0)
}

function adjustSize(clip c, float "sharpness")
{
    sharpness = default(sharpness, 10.)

    w = c.width
    h = c.height
    w = w*1080/h
    w = (w % 2 == 0) ? w : w + 1
    h = 1080

    return c.height == h ? c : c.gaussResize(w, h, p = sharpness)
}

function Curves(clip c, string "bluePoints", string "redPoints")
{
    return StrLen(bluePoints) == 0 && StrLen(redPoints) == 0 ? c : c.\
           ConvertBits(16).ConvertToPlanarRGB.ApplyGradationCurves(bluePoints=bluePoints, redPoints=redPoints).ConvertBits(8)
}

function AdjustColor(clip c, int "ou", int "ov", float "red", float "grn", float "blu", int "x", int "y", int "w", int "h",\
                     float "lo_th", float "hi_th", int "scale", int "lock_chan", bool "gam_mac", string "redPoints", string "bluePoints",\
                     float "sat_0", float "sat",\
                     string "r_expr", string "g_expr", string "b_expr")
{
    ou = Default(ou, 0)
    ov = Default(ov, 0)
    red = Default(red, 1)
    grn = Default(grn, 1)
    blu = Default(blu, 1)
    x = Default(x, 20)
    y = Default(y, 20)
    w = Default(w, -20)
    h = Default(h, -20)
    lo_th = Default(lo_th, 0)
    hi_th = Default(hi_th, 0.1)
    scale = Default(scale, 2)
    gam_mac = Default(gam_mac, true)
    lock_chan = Default(lock_chan, 1)
    redPoints = Default(redPoints, "")
    bluePoints = Default(bluePoints, "")
    sat = Default(sat, 1)
    sat_0 = Default(sat_0, 1)

    # The 2025 colour stage read its input as limited range (LSMASH and ColorYUV tagged it so), also in the RGB conversion
    # below, and the per-clip values were tuned on that reading. The new deshake output is tagged full range (BT.709): it is
    # read as limited range here too (2026-12-21), so a clip without ou / ov looks as before. The matrix comes from _Matrix
    # (2025: BT.601 data, now BT.709 data, each decoded with its own); the way back is BT.601, as in 2025.
    c = c.propSet("_ColorRange", 1)
    c = (ou == 0 && ov == 0) ? c : c.ColorYUV(off_u=ou, off_v=ov)
#return c.histogram("levels")
#return c.ConvertToRGB.histogram("levels").ConvertToYV24()
    c = sat_0 == 1 ? c : c.tweak(sat=sat_0, coring=false)
/*
    c = gam_mac ? c.ConvertToRGB().\
       GamMac(LockChan=lock_chan, Scale=scale, loTh=lo_th, hiTh=hi_th, RedMul=red, GrnMul=grn, BluMul=blu, verbosity=5, show=false, x=x, y=y, w=w, h=h).\
       Curves(redPoints = redPoints, bluePoints = bluePoints).\
       ConvertToYV24() : c
*/
    if (gam_mac)
    {
        c = c.ConvertToRGB().\
            GamMac(LockChan=lock_chan, Scale=scale, loTh=lo_th, hiTh=hi_th, RedMul=red, GrnMul=grn, BluMul=blu, verbosity=5, show=false, x=x, y=y, w=w, h=h).\
            Curves(redPoints = redPoints, bluePoints = bluePoints)
#        c = c.ConvertToPlanarRGBA
/*
b > r && b > g && b - r > 0.5 && b - g > 0.5 ? b = (r + g) / 2 : b
*/
#        c = Expr(c.ExtractR, c.ExtractG, c.ExtractB, "x", "y", "z x > z y > & z x - 0.5 > z y - 0.5 > & x y + 2 / z ? z ?", format = "RGBP")
        re = defined(r_expr)
        ge = defined(g_expr)
        be = defined(b_expr)
        if (re || ge || be)
        {
            c = Expr(c.ExtractR, c.ExtractG, c.ExtractB, (re ? r_expr : "x"), (ge ? g_expr : "y"), (be ? b_expr : "z"), format = "RGBP")
        }
#        c = c.histogram("levels")
        c = c.ConvertToYV24()
    }
    c = sat == 1 ? c : c.tweak(sat=sat, coring=false)

#    c = c.AdjustDiv2(1, 2)

    return c
}

function AdjustColorWB(clip c, y_gamma)
{
    c = c.tweak(sat=0, coring=false)
    c = c.Filter()
    c = c.ColorYUV(autogain=true, gamma_y = y_gamma)

    return c
}

function Filter_0(clip c)
{
    bsize = 8
    over = 4
    chrom = true
    hp = 16
    vp = 16
    search_v = 3
    dct_v = 1

    super = c.MSuper(pel=1, sharp=1, hpad=hp, vpad=vp, rfilter=4)
#return super.info

    backward_vec1 = MAnalyse(super, isb = true, delta = 1, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
    backward_vec2 = MAnalyse(super, isb = true, delta = 2, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
    backward_vec3 = MAnalyse(super, isb = true, delta = 3, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
    forward_vec1 = MAnalyse(super, isb = false, delta = 1, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
    forward_vec2 = MAnalyse(super, isb = false, delta = 2, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
    forward_vec3 = MAnalyse(super, isb = false, delta = 3, blksize=bsize, overlap=over, chroma=chrom, search=search_v, dct=dct_v)
#    return c.MDegrain2(super, backward_vec1,forward_vec1,backward_vec2,forward_vec2,thSAD=4000)
    return c.MDegrain3(super, backward_vec1,forward_vec1,backward_vec2,forward_vec2,backward_vec3,forward_vec3,thSAD=400)
}

function Filter(clip c, int "th_SAD", int "th_SADC", float "sigma_y", float "sigma_c", int "dct", int "tr", bool "RefineMotion", bool "contrasharp",\
                int "blksize", int "overlap", int "hpad", int "vpad", bool "truemotion", int "prefilter", float "fft_sharp", bool "out16")
{
    # out16 (2026-12-23, 1977-1979 part 2): keep the 16-bit result of the filters (with filter16 = true) instead of rounding it
    # to 8 bit: the smooth denoised darks keep their fractions for the colour stage (tests\2026-12-23-shadows-16bit)
    out16 = default(out16, false)
    Assert(!out16 || filter16, "Filter: out16 needs global filter16 = true")
    sigma_y = default(sigma_y, 2)
    sigma_c = default(sigma_c, 4)
    th_SAD = default(th_SAD, 900)
    th_SADC = default(th_SADC, 900)
    dct = default(dct, 0)
    tr = default(tr, 9)
    RefineMotion = default(RefineMotion, true)
    contrasharp = default(contrasharp, true)
    truemotion = default(truemotion, true)
    fft_sharp = default(fft_sharp, 0)

    new_w = (c.width + 15) / 16
    new_w = new_w * 16
    new_h = (c.height + 15) / 16
    new_h = new_h * 16
    dh = new_h - c.height
    dw = new_w - c.width
    c = c.addBorders(0, 0, dw, dh)

    c = filter16 ? c.convertBits(16) : c
#c = c.Spline64Resize(960, 720)
#c = c.SMDegrain(tr=tr, globals=3, thSAD=th_SAD, thSADC=th_SADC, dct=dct, blksize=blksize, overlap=overlap)
    c = th_SAD == 0 && th_SADC == 0 ? c : c.SMDegrain(tr=tr, thSAD=th_SAD, thSADC=th_SADC, dct=dct, blksize=blksize, overlap=overlap, search=3, truemotion=truemotion,\
                                                      RefineMotion=RefineMotion, prefilter=prefilter, contrasharp=contrasharp, globals=0, pel=1, subpixel=1,\
                                                      hpad=hpad, vpad=vpad)
    c = (sigma_y == 0 && fft_sharp == 0) ?\
                       c : c.fft3dfilter(bw=64, bh=64, ow=32, oh=32, sigma=sigma_y/8, sigma2=sigma_y/4, sigma3=sigma_y, sigma4=sigma_y, plane=0, wintype=0, bt = 5, ncpu=6, sharpen=fft_sharp)
    c = sigma_c == 0 ? c : c.fft3dfilter(bw=64, bh=64, ow=32, oh=32, sigma=sigma_c/8, sigma2=sigma_c/4, sigma3=sigma_c, sigma4=sigma_c, plane=3, wintype=0, bt = 5, ncpu=6)

#c = c.SincResize(1440, 1080)
    c = (filter16 && !out16) ? c.convertBits(8) : c

    return c.crop(0,0,-dw,-dh)
}

function AdjustFrameRate(clip c, string "preset_p", string "output_p", int "blksize_p")
{
    preset_p = Default(preset_p, "Slow")
    output_p = Default(output_p, "Flow")
    blksize_p = Default(blksize_p, 12)
#    c = c.Histogram("levels").info
    c = c.FrameRateConverter(Output=output_p, Preset=preset_p, NewNum=24, NewDen=1, blksize=blksize_p)#, Dct=1, DctRe=1)#, stp=false)
    return c
}

function RemoveDirt(clip input, bool "_grey", int "repmode")
{
    new_w = (input.width + 15) / 16
    new_w = new_w * 16
    new_h = (input.height + 15) / 16
    new_h = new_h * 16
    dh = new_h - input.height
    dw = new_w - input.width
    input = input.addBorders(0, 0, dw, dh)

    _grey=default(_grey, false)
	repmode=default(repmode, 16)
	clmode=17
	clensed=Clense(input, grey=_grey, cache=4)
	sbegin = ForwardClense(input, grey=_grey, cache=-1)
	send = BackwardClense(input, grey=_grey, cache=-1)
	alt=Repair(SCSelect(input, sbegin, send, clensed, debug=true), input, mode=repmode, modeU = _grey ? -1 : repmode )
	restore=Repair(clensed, input, mode=repmode, modeU = _grey ? -1 : repmode)
	corrected=RestoreMotionBlocks(clensed, restore, neighbour=input, alternative=alt, gmthreshold=70, dist=1, dmode=2, debug=false, noise=10, noisy=12, grey=_grey)
    return corrected.crop(0,0,-dw,-dh)
	return RemoveGrain(corrected, mode=clmode, modeU = _grey ? -1 : clmode ).crop(0,0,-dw,-dh)
}

function gamma(clip c, int "gamma")
{
    return c.autolevels(minRng=0, ignore_low=0, ignore_high=0, gamma=gamma/1000.0)
}

function gamma_f(clip c, float "gamma")
{
    return c.autolevels(filterRadius = 0, minRng=0, ignore_low=0.0003, ignore_high=0.0003, gamma=gamma)
}

function gamma_f_dr(clip c, float "gamma")
{
    return c.autolevels(minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=gamma)
}

function color_uv(clip c, int off_u, int off_v)
{
    return c.colorYUV(off_u = off_u, off_v = off_v)
}

function offset_y(clip c, int off_y)
{
    return c.colorYUV(off_y = off_y)
}

function PrepareMask(clip c, int "off_y", float "ignore_low", float "ignore_high",\
                     int "mask_tolerance", int "border_r", int "border_b", int "mask_w", int "mask_h",\
                     int "dw1", int "dh1")
{
    mask_w = default(mask_w, 192)
    mask_h = default(mask_h, 128)

    off_y=default(off_y, 0)
    ignore_low=default(ignore_low, 0.2)
    ignore_high=default(ignore_high, 0.1)
    mask_tolerance=default(mask_tolerance, 100)
    border_r=default(border_r, 0)
    border_b=default(border_b, 0)

#    c = c.Spline64Resize(1728, 1296).crop(0, 0, -288, -216) # 120%

#mask_hs = c.crop(0, 0, mask_w, mask_h).maskHS(minSat = 0, maxSat = 8, realcalc = true)
#return c.crop(0, 0, mask_w, mask_h).extractV.ConvertToPlanarRGBA().resetMask.ColorKeyMask($808080, 10).\
#       Invert("A").showAlpha.convertToRGB32
#return c.crop(0, 0, mask_w, mask_h).extractU.ConvertToPlanarRGBA().resetMask.ColorKeyMask($808080, 10).\
#       Invert("A").showAlpha.convertToRGB32

    mask = c.crop(0, 0, mask_w, mask_h).\
             colorYUV(off_y = off_y, autowhite=true).extractY.\
             autoLevels(ignore_low=ignore_low, ignore_high=ignore_high, filterRadius=0, minRng=0, border_r=border_r, border_b=border_b, debug=false)
#return mask
    mask = mask.addBorders(0, 0, c.width - mask_w, c.height - mask_h)
    mask = mask.letterbox(0, c.height - mask_h, 0, c.width - mask_w, color = $ffffff)
    mask = mask.ConvertToPlanarRGBA()
#return mask
    mask = mask.expr("sx 40 < sy 0 == & 0 x ?")
#return mask.ConvertToRGB32
    mask = mask.Blur(1.5).Blur(1.5).Blur(1.5)
    mask = mask.ColorKeyMask($000000, mask_tolerance).Invert("A").showAlpha.convertToRGB32
#return mask.crop(0,0,mask_w,mask_h).stackVertical(mask_hs.convertToRGB32)

    mask = mask.MaskUpdate(mask_w = mask_w, mask_h = mask_h)
#return mask
    dw = 600 #440 #288
    dh = 450 #330 #216
    mask = mask.Spline64Resize(c.width + dw, c.height + dh)#.crop(0, 0, -288, -216) # 120%

    dw1 = default(dw1, 20)
    dh1 = default(dh1, 15)
    mask = mask.crop(dw1, dh1, 0, 0).addBorders(0, 0, dw1, dh1)
    mask = mask.Blur(1.5)
    mask = mask.MaskUpdate(mask_w = mask_w * (c.width + dw)/c.width, mask_h = mask_h * (c.width + dw)/c.width).crop(0, 0, -dw, -dh)
    return mask
}

function add_blank_audio(clip v)
{
    a = BlankClip(v, audio_rate = 48000, channels = 2).killVideo
    v = v.audioDub(a)
    return v
}

global g_expr_add_mask_for_blur = ""
global g_expr_replace_mask_for_copy = ""

function fill_wedges(clip c, float "a", int "t_dh", int "r_dw", int "b_dh", int "l_dw")
{
    t_dh = default(t_dh,  0) # intentionally since will be blurred
    r_dw = default(r_dw, 10)
    b_dh = default(b_dh, 10)
    l_dw = default(l_dw, 10)

    t_dh_s = Format("{}", t_dh)
    r_dw_s = Format("{}", r_dw)
    b_dh_s = Format("{}", b_dh)
    l_dw_s = Format("{}", l_dw)

    tg = tan(a/180.*pi())
    w = c.width/2. - c.height/2.*tan(a/2./180.*pi())
    h = w*tg

    w_s = Format("{}", w)
    ih_s = Format("{}", int(round(h)))
    tg_s = Format("{}", tg)

#   expM = "sx 950 < sy 950 sx - 19 / 30 + < & 255 x ?"
    global g_expr_add_mask_for_blur = "sx " + w_s + " < sy " + w_s + " sx - " + tg_s + " * " + t_dh_s + " + 10 + < & 255 x ?"
#   expMt = "sx 950 < sy 950 sx - 19 / 30 + < & 255 0 ?"
    global g_expr_replace_mask_for_copy = "sx " + w_s + " < sy " + w_s + " sx - " + tg_s + " * 10 + < & 255 0 ?"
     
#   expY = "sx 950 < sy 950 sx - 19 / 10 + < & x[0,48] x ?"
    expY = "sx " + w_s + " < sy " + w_s + " sx - " + tg_s + " * " + t_dh_s + " + < & x[0," + ih_s + "] x ?"
    expC = expY
    c = c.expr(expY, expC, expC)

#   exp = "width sx - 950 < height sy - 950 width sx - - 19 / 10 + < & x[0,-48] x ?"
    exp = "width sx - " + w_s + " < height sy - " + w_s + " width sx - - " + tg_s + " * " + b_dh_s + " + < & x[0,-" + ih_s + "] x ?"
    c = c.expr(exp, exp, exp)

    h = c.height/2. - c.width/2.*tan(a/2./180.*pi())
    w = h*tg
    h_s = Format("{}", h)
    iw_s = Format("{}", int(round(w)))

#   exp = "sy 680 < width sx - 680 sy - 19 / 10 + < & x[-36,0] x ?"
    exp = "sy " + h_s + " < width sx - " + h_s + " sy - " + tg_s + " * " + r_dw_s + " + < & x[-" + iw_s + ",0] x ?"
    c = c.expr(exp, exp, exp)

#   exp = "height sy - 680 < sx 680 height sy - - 19 / 10 + < & x[36,0] x ?"
    exp = "height sy - " + h_s + " < sx " + h_s + " height sy - - " + tg_s + " * " + l_dw_s + " + < & x[" + iw_s + ",0] x ?"
    c = c.expr(exp, exp, exp)

    return c
}

function prepare_solid_mask(clip c, int "w", int "h", int "r")
{
    r = default(r, 40)

    w_s = Format("{}", w)
    h_s = Format("{}", h)
    r_s = Format("{}", r)

#   exp = "160 mw^ 170 mh^ 40 rr^ mw rr - mwr^ mh rr - mhr^ sx mw < sy mh < & sx mwr < sy mhr < | sx mwr - dup * sy mhr - dup * + rr rr * < | & 255 0 ?"
    exp = w_s + " mw^ " + h_s + " mh^ " + r_s + " rr^ mw rr - mwr^ mh rr - mhr^ sx mw < sy mh < & sx mwr < sy mhr < | sx mwr - dup * sy mhr - dup * + rr rr * < | & 255 0 ?"
    return c.trim(0, -1).extractY.expr(exp).convertToYV24
}

function deScratchBlock(clip c, clip "in_mask", clip "in_block", int "x", int "w", int "y", int "h",\
                        int "minlen", int "blurlen", float "maxangle", bool "slope", int "ratio")
{
    x = default(x, 1110)
    w = default(w, 90)
    y = default(y, 0)
    h = default(h, 280)
    minlen = default(minlen, 10)
    blurlen = default(blurlen, 6)
    maxangle = default(maxangle, 45)
    slope = default(slope, true)
    ratio = default(ratio, 1)

    c = c.extractY.convertToYV24

    b = c.crop(x, y, w, h)
    if (ratio != 1 && !slope && !defined(in_mask) && !defined(in_block))
    {
        b = b.spline64Resize(w/ratio, h/ratio)
    }
    
    mask = BlankClip(b) #length = v92.frameCount, width = v92.width, height = v92.height, pixel_type="YV12")
    if (slope)
    {
        m_r = mask.mt_lutspa(mode="relative", expr="x 0.6 - y 0.5 * - 10 * 256 *", chroma="-128")
        m_l = mask.mt_lutspa(mode="relative", expr="y 0.5 * x 0.1 - - 10 * 256 *", chroma="-128")
        mask = m_r.mt_logic(m_l, mode = "or")
    }
    else
    {
        if (defined(in_mask))
        {
            mask = in_mask
            w = mask.width
            h = mask.height
        }
        else
        {
            mask = mask.mt_lutspa(mode="relative", expr="0", chroma="-128")
        }
    }

    if (defined(in_block))
    {
        in_block = in_block#.colorYUV(off_y = 20)
        b = in_block.mt_merge(b, mask, luma = true)
    }
    else
    {
        b_ds = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = minlen, maxlen = 600,\
                           blurlen = blurlen, maxangle = maxangle, modeY = 1)#.colorYUV(off_y = 20)
        if (ratio != 1 && !slope && !defined(in_mask) && !defined(in_block))
        {
            b = b.spline64Resize(w, h)
            b_ds = b_ds.spline64Resize(w, h)
            # The mask was made at the downscaled size: at w / ratio x h / ratio, mt_merge read past it
            # (garbage, a different result in every process; fixed 2027-01-01, only 097-128 v107 and v109 use ratio).
            mask = mask.PointResize(w, h)
        }
        b = b_ds.mt_merge(b, mask, luma = true)
    }
 #b = mask
#    cds = c.crop(0, 0, x, h).stackHorizontal(b).stackHorizontal(c.crop(x + w, 0, 0, h)).\
#          stackVertical(c.crop(0, h, 0, 0))

    if (y != 0)
    {
        if (x != 0)
        {
            if (y + h < c.height)
            {
                if (x + w < c.width)
                {
                    cds = c.crop(0, 0, 0, y).stackVertical(\
                        c.crop(0, y, x, h).stackHorizontal(b).stackHorizontal(c.crop(x + w, y, 0, h)).\
                            stackVertical(c.crop(0, y + h, 0, 0)))
                }
                else
                {
                    cds = c.crop(0, 0, 0, y).stackVertical(\
                        c.crop(0, y, x, h).stackHorizontal(b).\
                            stackVertical(c.crop(0, y + h, 0, 0)))
                }
            }
            else
            {
                cds = c.crop(0, 0, 0, y).stackVertical(\
                    c.crop(0, y, x, h).stackHorizontal(b).stackHorizontal(c.crop(x + w, y, 0, h)))
            }
        }
        else
        {
            cds = c.crop(0, 0, 0, y).stackVertical(\
                b.stackHorizontal(c.crop(x + w, y, 0, h)).\
                    stackVertical(c.crop(0, y + h, 0, 0)))
        }
    }
    else
    {
        cds = c.crop(0, 0, x, h).stackHorizontal(b).stackHorizontal(c.crop(x + w, 0, 0, h)).\
              stackVertical(c.crop(0, h, 0, 0))

    }
#    return c.interleave(cds)
    return cds
}

# deblockJpeg - removes the JPEG block structure of the 2K MJPEG scans with SmoothD2
# (needs our own SmoothD2.dll build >= b10c964: AviSynth+ interface, Y8/YV24, Qtype 3).
#
# The scanner's lossy stage coded luma in 8x8 blocks and chroma at half resolution (4:2:0, one sample per
# pixel pair 0-1, 2-3, ... in both directions) in 8x8 blocks, i.e. 16x16 in the 4:4:4 file. The grid starts
# at (0,0), so apply it to the uncropped scan (full = last), before any crop, resize or rotation.
# Do not apply it to the 720p scan (v0): it has no block grid.
#
# Each plane is deblocked separately as Y8. Chroma is halved by averaging the pixel pairs exactly (the
# 8x8 blocks line up again), deblocked there and resized back with `upsize`.
#
#   quant   luma strength (SmoothD2 quant)                                    default 10
#   quantc  chroma strength, 0 = chroma untouched                              default 6
#   qtype   SmoothD2 Qtype; 3 = mpeg inter (the plugin's default 1 hardly deblocks)   default 3
#   upsize  resizer for the chroma back to full size                          default "Spline36Resize"
#           (round trip of the scanner's chroma: Bicubic b=0 c=0.5, Blackman, Spline16/36/64, Lanczos3 all equal)
#
# Input Y8 (luma only, returns Y8) or YV24. Frame properties are kept.
# Tested 2026-12-14 on v165 (colour) and v391 (B&W), wrk\1977-1979-0\tests\2026-12-14-smoothd2.
function deblockJpeg(clip c, int "quant", int "quantc", int "qtype", string "upsize")
{
    quant  = Default(quant, 10)
    quantc = Default(quantc, 6)
    qtype  = Default(qtype, 3)
    upsize = Default(upsize, "Spline36Resize")
    Assert(c.BitsPerComponent == 8 && (c.IsY || (c.Is444 && !c.IsRGB && !c.IsYUVA)), "deblockJpeg: input must be 8-bit Y8 or YV24")
    Assert(c.width % 2 == 0 && c.height % 2 == 0, "deblockJpeg: width and height must be even")

    y = c.ExtractY.SmoothD2(quant = quant, Qtype = qtype)
    r = c.IsY ? y : \
        quantc == 0 ? CombinePlanes(y, c, c, planes = "YUV", source_planes = "YUV", pixel_type = "YUV444P8") : \
        CombinePlanes(y, c.ExtractU.deblockJpegChroma(quantc, qtype, upsize), c.ExtractV.deblockJpegChroma(quantc, qtype, upsize), \
                      planes = "YUV", source_planes = "YYY", pixel_type = "YUV444P8")
    return r.propCopy(c)   # ExtractY drops a frame property; give back exactly the input's
}

# one full-size chroma plane (Y8): exact pair average to half size, deblock, back to full size
function deblockJpegChroma(clip p, int quantc, int qtype, string upsize)
{
    h = p.Expr("x x[1,0] + x[0,1] + x[1,1] + 4 /").SeparateColumns(2).SelectEvery(2, 0).SeparateRows(2).SelectEvery(2, 0)
    return Apply(upsize, h.SmoothD2(quant = quantc, Qtype = qtype), p.width, p.height)
}

# ConvertToRGB32 with the clip's own matrix and range. Like ConvertToRGB32() without a matrix it takes
# _Matrix/_ColorRange from the frame properties of frame 0 (one matrix for the whole clip), but stops
# with an error instead of silently assuming Rec601 limited when they are missing: old plugins
# (AutoLevels, Deflicker before 2026-12-14) drop the properties. The 1977-1979 scans (2K and 720p) are
# BT.601 full range (_Matrix=5, _ColorRange=0), i.e. "601:f".
# RGB frames carry _Matrix=0, so the way back to YUV needs an explicit matrix.
function ConvertToRGB32FromProps(clip c, bool "interlaced")
{
    Assert(c.propGetType("_Matrix") == 1 && c.propGetType("_ColorRange") == 1, \
           "ConvertToRGB32FromProps: frame 0 has no _Matrix/_ColorRange frame property")
    Assert(c.propGetInt("_Matrix") != 2, "ConvertToRGB32FromProps: _Matrix of frame 0 is 2 (unspecified)")
    return c.ConvertToRGB32(interlaced = Default(interlaced, false))
}

# Exact replica of UnsharpMask from warpsharp.dll (plugins64, 2011 x64 build of the WarpSharp package) in AviSynth+ Expr,
# for any 8-bit planar YUV clip: the plugin takes only YV12 / YUY2, and YV24 crashes the process without an error message.
# blur = (2*radius+1)^2 box mean, truncated, frame edges repeated; where |x - blur| > threshold:
# x + floor((x - blur) * strength / 128), clipped to 0..255. Luma only, chroma passes through (as in the plugin).
# Bit-identical to the plugin (2026-12-17, YV12, strength/radius/threshold 500/5/1, 64/3/8, 128/1/0), on YV24 the same
# luma as convertToYV12().UnsharpMask(); defaults as in the plugin.
function UnsharpMaskExpr(clip c, int "strength", int "radius", int "threshold")
{
    strength  = Default(strength, 64)
    radius    = Default(radius, 3)
    threshold = Default(threshold, 8)
    Assert(c.IsPlanar() && c.IsYUV() && c.BitsPerComponent() == 8, "UnsharpMaskExpr: 8-bit planar YUV only")
    Assert(radius >= 1 && radius <= 7, "UnsharpMaskExpr: radius 1..7 (the box sums are kept in 16 bit)")
    n = 2 * radius + 1
    h = ""
    v = ""
    for (i = -radius, radius) {
        h = h + "x[" + String(i) + ",0] " + (i > -radius ? "+ " : "")
        v = v + "x[0," + String(i) + "] " + (i > -radius ? "+ " : "")
    }
    y  = c.ExtractY()
    hs = y.Expr(h, format="Y16", scale_inputs="none")      # horizontal sums (at most n * 255)
    bs = hs.Expr(v, scale_inputs="none")                    # box sums (at most n * n * 255)
    e  = "y " + String(n * n) + " / floor B^ x B - D@ abs " + String(threshold) + " > x D " + String(strength) +\
         " * 128 / floor + x ? 0 max 255 min"
    ys = Expr(y, bs, e, format="Y8", scale_inputs="none")
    return CombinePlanes(ys, c, c, planes="YUV", source_planes="YUV", sample_clip=c)
}

# "pre500" (user's choice 2026-12-21 after tests\2026-12-19-usm, over plain USM 500 / 400 / 300): the USM detail is taken
# from a 3x3-blurred copy (RemoveGrain 12) and added to the clip, luma = x + (USM(pre) - pre), chroma unchanged. It sharpens
# the larger structures as before but amplifies the grain less. With pre = x it is exactly UnsharpMaskExpr.
function UnsharpMaskPre(clip c, int "strength", int "radius", int "threshold")
{
    pre = c.RemoveGrain(12)
    return Expr(c, pre.UnsharpMaskExpr(strength = strength, radius = radius, threshold = threshold), pre, "x y + z -", "x", "x")
}

# UnsharpMaskPre in float (user's choice 2026-12-23 after tests\2026-12-22-shadows-usm, the sharp stage from then on): luma =
# x + (pre - boxmean(pre)) * strength / 128, pre = RemoveGrain(12) of the luma, box (2 * radius + 1)^2 with the frame edges
# repeated, no threshold and no truncation. UnsharpMaskPre's integer steps (0 for d = 1, +7 for d = 2 at threshold 1, d = pre -
# truncated mean) switched on and off from pixel to pixel on smooth areas: light worm-like specks on snow and dark cloth (033-064
# render). Here the added detail changes smoothly with the picture. Chroma unchanged.
function UnsharpMaskPreF(clip c, int "strength", int "radius")
{
    strength = Default(strength, 500)
    radius   = Default(radius, 5)
    Assert(c.IsPlanar() && c.IsYUV() && c.BitsPerComponent() == 8, "UnsharpMaskPreF: 8-bit planar YUV only")
    n = 2 * radius + 1
    h = ""
    v = ""
    for (i = -radius, radius) {
        h = h + "x[" + String(i) + ",0] " + (i > -radius ? "+ " : "")
        v = v + "x[0," + String(i) + "] " + (i > -radius ? "+ " : "")
    }
    y   = c.ExtractY()
    pre = y.RemoveGrain(12)
    bs  = pre.Expr(h, format = "Y32").Expr(v)              # box sums in float
    ys  = Expr(y, pre, bs, "x y z " + String(n * n) + ".0 / - " + String(strength / 128.0, "%.6f") + " * + 0 max 255 min", format = "Y8")
    return CombinePlanes(ys, c, c, planes = "YUV", source_planes = "YUV", sample_clip = c)
}

# ConvertYUVMatrix: 8-bit YV24 -> YV24 with another matrix and/or range, as one Expr per plane in float (one rounding, no RGB
# clipping; within 1 of AviSynth's 32-bit float RGB round trip on all U/V pairs, tested 2026-12-21). from / to: "Rec601", "PC.601", "Rec709", "PC.709" (Rec = limited range 16..235 / 16..240, PC = full range).
# Sets _Matrix (601: 6, 709: 1) and _ColorRange (PC: 0, Rec: 1) for "to".
function s8_kr(string m) { return (FindStr(m, "601") > 0) ? 0.299 : 0.2126 }
function s8_kb(string m) { return (FindStr(m, "601") > 0) ? 0.114 : 0.0722 }
function s8_full(string m) { return LeftStr(m, 3) == "PC." }
function s8_f(float x) { return String(x, "%.12f") }

function ConvertYUVMatrix(clip c, string from, string to)
{
    Assert(c.BitsPerComponent == 8 && c.Is444 && !c.IsRGB, "ConvertYUVMatrix: input must be 8-bit YV24")
    Assert((from == "Rec601" || from == "PC.601" || from == "Rec709" || from == "PC.709") && \
           (to == "Rec601" || to == "PC.601" || to == "Rec709" || to == "PC.709"), "ConvertYUVMatrix: unknown matrix")
    kr  = s8_kr(from)
    kb  = s8_kb(from)
    kg  = 1. - kr - kb
    kr2 = s8_kr(to)
    kb2 = s8_kb(to)
    kg2 = 1. - kr2 - kb2
    a   = 2. * (1. - kr)
    b   = 2. * (1. - kb)
    a2  = 2. * (1. - kr2)
    b2  = 2. * (1. - kb2)
    # normalised input: y 0..1, u v -0.5..0.5
    sy  = s8_full(from) ? 255. : 219.
    oy  = s8_full(from) ? 0. : 16.
    sc  = s8_full(from) ? 255. : 224.
    pre = "x " + s8_f(oy) + " - " + s8_f(sy) + " / YN^ y 128 - " + s8_f(sc) + " / UN^ z 128 - " + s8_f(sc) + " / VN^ "
    # through RGB (R = y + a v, B = y + b u, G = (y - kr R - kb B) / kg) into the target matrix, all linear:
    cyu = b * (kb2 - kg2 * kb / kg)
    cyv = a * (kr2 - kg2 * kr / kg)
    ty  = "YN UN " + s8_f(cyu) + " * + VN " + s8_f(cyv) + " * + "
    tu  = "UN " + s8_f((b - cyu) / b2) + " * VN " + s8_f(cyv / b2) + " * - "
    tv  = "VN " + s8_f((a - cyv) / a2) + " * UN " + s8_f(cyu / a2) + " * - "
    sy2 = s8_full(to) ? 255. : 219.
    oy2 = s8_full(to) ? 0. : 16.
    sc2 = s8_full(to) ? 255. : 224.
    ey  = pre + ty + s8_f(sy2) + " * " + s8_f(oy2) + " +"
    eu  = pre + tu + s8_f(sc2) + " * 128 +"
    ev  = pre + tv + s8_f(sc2) + " * 128 +"
    r = Expr(c.ExtractY, c.ExtractU, c.ExtractV, ey, eu, ev, format = "YUV444P8")
    return r.propCopy(c).propSet("_Matrix", (FindStr(to, "601") > 0) ? 6 : 1).propSet("_ColorRange", s8_full(to) ? 0 : 1)
}

# ---- Colour stage in float (1977-1979 B&W blocks, 2026-12-23; tests\2026-12-23-shadows-16bit on the NAS) ----------------------
# Part 2 keeps SMDegrain's 16-bit result (Filter out16) and writes vNNNf.mp4 as lossless 12-bit, full range. The 8-bit f had
# 1-level steps in its smooth darks, and the colour stage (per-frame levels x1.5-2, shadow lift up to x9 at black) turned them
# into flat patches with hard edges. The colour blocks now work on the luma in float, in 8-bit units (0..255 with fractions), so
# their Expr strings stay as they were; s8_toYV24 dithers the result to 8 bit at the end. The AutoLevels plugin they replace is
# 8 bit only. With global s8_q8 = true (set after the imports) the functions round where the 8-bit plugin chain rounded: on 8-bit
# input they then give the old chain's output (check of all blocks of 001-128, 2026-12-23).
# (kept when this file is imported again, e.g. by the batch master after a stage script imported it)
try { global s8_q8 = s8_q8 } catch (err) { global s8_q8 = false }
try { global s8_al_count = s8_al_count } catch (err) { global s8_al_count = 0 }   # numbers the globals of the s8_autoLevelsF
                                                                                    # instances (ScriptClip sees only globals)

function s8_q(clip y) { return s8_q8 ? y.Expr("x 0.5 + floor") : y }

# luma of an 8-bit or high bit depth full-range clip as float, 8-bit units (12-bit: x * 255 / 4095)
function s8_lumaF(clip c) { return c.ExtractY().ConvertBits(32, fulls = true, fulld = true).Expr("x 255 *") }

# = autolevels(input_low, output_low, input_high, output_high, autolevel = false) of the AutoLevels plugin on the luma: clamp to
# input_low..input_high, map linearly to output_low..output_high (plugin: rounded; checked on v111d)
function s8_levelsF(clip y, int "input_low", int "output_low", int "input_high", int "output_high")
{
    il = Default(input_low, 0)
    ol = Default(output_low, 0)
    ih = Default(input_high, 255)
    oh = Default(output_high, 255)
    return y.Expr("x " + String(il) + " max " + String(ih) + " min " + String(il) + " - " + String(oh - ol) + " * " + \
                  String(ih - il) + " / " + String(ol) + " +").s8_q()
}

# = autoLevels / autolevels(filterRadius, minRng = 0, ignore_low, ignore_high, gamma = 1.) of the AutoLevels plugin on the luma.
# Per frame the ignore_low / ignore_high points of the 8-bit rounding (YPlaneMin / YPlaneMax, as the plugin: identical on all
# frames of v52 with filterRadius = 0), averaged over the frames within +-filterRadius of the clip, then a linear stretch to
# 16..235, clamped. No scene detection (a clip is one scene, Ilya 2026-12-23; the plugin restarted its average at brightness
# jumps, e.g. a camera start). The averages keep their fractions (the plugin rounds them to whole levels, and so does s8_q8).
# The blocks' second autolevels(filterRadius=9) had the first one's ignore values in 124 of 128 blocks of 001-128: a no-op in
# 8 bit, because the first left >= 0.3 % of the pixels at exactly 16 and 235. In float the pixels just above the low point keep
# their fractions, the shadow lift spreads them to ~16-24, and a second stretch would clip them again (v52: mean -1 level), so
# those blocks leave it out. v107-v110 (ignore_high 0.009) keep it with ignore_low = 0: the low end stays at 16, as in 8 bit.
function s8_autoLevelsF(clip y, int "filterRadius", float "ignore_low", float "ignore_high", int "head", int "tail", bool "clamp")
{
    r  = Default(filterRadius, 0)
    # head / tail: frames before head (after tail) take the points of frame head (tail). For a clip start levelled by
    # deFlickOverlappedBck: its frames match the anchor in the tile means, not in the extremes (an overexposed start keeps
    # compressed highlights), and their own points would stretch them away again (2026-12-25, tests\2026-12-25-adjust).
    hd = Default(head, 0)
    tl = Default(tail, y.FrameCount - 1)
    # clamp = true: the averaging window (+-filterRadius) also stays within head .. tail, so the frames outside them (camera
    # start / stop) don't enter the other frames' averages (2026-12-27, tests\2026-12-27-colour-last-frames). Default false:
    # the window is clamped to the clip only, as before. No effect with filterRadius = 0.
    c0 = Default(clamp, false) ? hd : 0
    c1 = Default(clamp, false) ? tl : y.FrameCount - 1
    il = String(Default(ignore_low, 0.003) * 100., "%.6f")
    ih = String(Default(ignore_high, 0.003) * 100., "%.6f")
    global s8_al_count = s8_al_count + 1
    g  = "s8_al" + String(s8_al_count)
    Eval("global " + g + " = y.Expr(" + chr(34) + "x 0.5 + floor" + chr(34) + ", format = " + chr(34) + "Y8" + chr(34) + ")")
    nl = chr(10)
    # each frame's points from a 1-frame Trim, not with an offset from current_frame, and own variable names per instance: the
    # input may itself come from a ScriptClip (the second autolevels of a block reads the first one's output), and its
    # evaluation, nested in this one, sets current_frame, last and the variables of its own script
    v  = g + "_"
    s  = v + "cf = min(max(current_frame, " + String(hd) + "), " + String(tl) + ")" + nl + v + "src = last" + nl + \
         v + "n0 = max(" + String(c0) + ", " + v + "cf - " + String(r) + ")" + nl + \
         v + "n1 = min(" + String(c1) + ", " + v + "cf + " + String(r) + ")" + nl + \
         v + "lo = 0." + nl + v + "hi = 0." + nl + \
         "for (" + v + "k = " + v + "n0, " + v + "n1) {" + nl + \
         "    " + v + "lo = " + v + "lo + YPlaneMin(" + g + ".Trim(" + v + "k, -1), " + il + ")" + nl + \
         "    " + v + "hi = " + v + "hi + YPlaneMax(" + g + ".Trim(" + v + "k, -1), " + ih + ")" + nl + \
         "}" + nl + \
         v + "lo = " + v + "lo / (" + v + "n1 - " + v + "n0 + 1)" + nl + \
         v + "hi = " + v + "hi / (" + v + "n1 - " + v + "n0 + 1)" + nl + \
         v + "lo = s8_q8 ? Round(" + v + "lo) : " + v + "lo" + nl + \
         v + "hi = s8_q8 ? Round(" + v + "hi) : " + v + "hi" + nl + \
         "Expr(" + v + "src, " + chr(34) + "x " + chr(34) + " + String(" + v + "lo, " + chr(34) + "%.6f" + chr(34) + ") + " + chr(34) + \
         " - 219 * " + chr(34) + " + String(max(" + v + "hi - " + v + "lo, 1.), " + chr(34) + "%.6f" + chr(34) + ") + " + chr(34) + \
         " / 16 + 16 max 235 min" + chr(34) + ")"
    return ScriptClip(y, s, local = true).s8_q()
}

# the colour block's luma curve (ex_y) in float; B&W blocks only (their chroma stays neutral: ex_u = "y", ex_v = "z")
function s8_exprF(clip y, string ex) { return y.Expr(ex).s8_q() }

# float luma (8-bit units) -> YV24, 8 bit, neutral chroma: through 16 bit (x * 256, the limited-range convention) with ordered
# dither (s8_q8: rounded)
function s8_toYV24(clip y)
{
    y16 = y.Expr("x 256 *", format = "Y16").propSet("_ColorRange", 1)
    return y16.ConvertToYUV444().ConvertBits(8, dither = s8_q8 ? -1 : 0)
}

# ---------------------------------------------------------------------------------------------------------------------------
# Colour stage in float, colour clips (2026-12-23, user: port GamMac / AutoLevels to float before the colour bundles render).
# The blocks work on YUV444PS with every plane in 8-bit units (s8_yuvF); AdjustColorF, s8_exprCF, s8_autoLevelsCF, s8_levelsCF,
# s8_offsetUVF and ConvertYUVMatrixF replace AdjustColor, expr(..., format = "YUV444P8"), autolevels (auto / fixed), colorYUV
# (off_u, off_v) and ConvertYUVMatrix; s8_toYUV8 dithers to 8 bit. With s8_q8 = true they round where the 8-bit chain rounded:
# 2025 f of v132 v133 v140 v146 (20 frames) within 1 of the 8-bit chain on 99.5-100 % of the pixels (the rest: float resize, and
# RGB rounding through the steep part of v140's blue curve, at most 4-6).

# YUV 4:4:4, 8..16 bit -> YUV444PS, every plane in 8-bit units: Y full scale (v * 255 / max, as s8_lumaF), U / V 128 + (v - mid) / 2^(b - 8)
function s8_yuvF(clip c)
{
    Assert(c.Is444 && !c.IsRGB, "s8_yuvF: input must be YUV 4:4:4")
    b = c.BitsPerComponent
    m = s8_f(Pow(2, b) - 1)
    h = s8_f(Pow(2, b - 1))
    s = s8_f(Pow(2, b - 8))
    ec = "x " + h + " - " + s + " / 128 +"
    return Expr(c, "x 255 * " + m + " /", ec, ec, format = "YUV444PS")
}

function s8_rgb8(clip r, clip g, clip b, string ex)
{
    return CombinePlanes(r.Expr(ex, format = "Y8"), g.Expr(ex, format = "Y8"), b.Expr(ex, format = "Y8"), \
                         planes = "RGB", source_planes = "YYY", pixel_type = "RGBP8").ConvertToRGB32()
}

# = AdjustColor on YUV444PS in 8-bit units (s8_yuvF). Same parameters; the input is read as BT.709 limited range (as AdjustColor reads
# the 12-bit f, full = false) or as full range, the f's real range (full = true, the default since 2026-12-29: user after the test
# tests\2026-12-29-colour-range, JOB 30; GamMac sees a lower-contrast RGB, nothing clipped), the way back is BT.601 limited range
# (as AdjustColor's ConvertToYV24). GamMac and Curves (GradationCurve) are 8-bit
# RGB only and act per channel as a curve: the float RGB goes through them twice, rounded down and one level up, stacked under the
# rounded frame that GamMac analyses (its window stays in that frame: the curve of the frame itself), and the two results are
# interpolated with the fraction. s8_q8: the rounded frame's result is used (= the 8-bit chain).
function AdjustColorF(clip c, int "ou", int "ov", float "red", float "grn", float "blu", int "x", int "y", int "w", int "h",\
                      float "lo_th", float "hi_th", int "scale", int "lock_chan", bool "gam_mac", string "redPoints", string "bluePoints",\
                      float "sat_0", float "sat", string "r_expr", string "g_expr", string "b_expr", string "matrix",\
                      int "head", int "tail", clip "ana", bool "full")
{
    Assert(c.PixelType == "YUV444PS", "AdjustColorF: input must be YUV444PS in 8-bit units (s8_yuvF)")
    # head / tail: GamMac analyses frame head (tail) for the frames before (after) it, so a clip start levelled by the master's
    # deflicker gets the anchor's white balance and levels, not its own (start-frame fix, 2026-12-25, tests\2026-12-25-adjust)
    hd = Default(head, 0)
    tl = Default(tail, c.FrameCount - 1)
    Assert(!(s8_q8 && (hd > 0 || tl < c.FrameCount - 1)), "AdjustColorF: head / tail with s8_q8 (the q8 output is the analysed frame)")
    # ana: GamMac analyses this clip (same ou / ov / sat_0 / matrix, rounded RGB) instead of c, and corrects c with the result.
    # For the d (s8_yuvF of vNNNd.mp4, before the dust filter and SMDegrain): GamMac's correction reacts to fine grain, and the
    # lossless f is smoother than the 2025 lossy one, which moved its stretch (v191 +6 levels, steep-lift clips up to +16;
    # 2026-12-27, tests\2026-12-27-old-look, JOB 6b). Not with s8_q8.
    Assert(!(s8_q8 && Defined(ana)), "AdjustColorF: ana with s8_q8 (the q8 output is the analysed frame)")
    Assert(!Defined(ana) || (ana.PixelType == "YUV444PS" && ana.Width == c.Width && ana.Height == c.Height && \
           ana.FrameCount == c.FrameCount), "AdjustColorF: ana must be YUV444PS in 8-bit units, of c's size and length")
    ou = Default(ou, 0)
    ov = Default(ov, 0)
    red = Default(red, 1)
    grn = Default(grn, 1)
    blu = Default(blu, 1)
    x = Default(x, 20)
    y = Default(y, 20)
    w = Default(w, -20)
    h = Default(h, -20)
    lo_th = Default(lo_th, 0)
    hi_th = Default(hi_th, 0.1)
    scale = Default(scale, 2)
    gam_mac = Default(gam_mac, true)
    lock_chan = Default(lock_chan, 1)
    redPoints = Default(redPoints, "")
    bluePoints = Default(bluePoints, "")
    sat = Default(sat, 1)
    sat_0 = Default(sat_0, 1)
    matrix = Default(matrix, "Rec709")
    full = Default(full, true)

    yy = c.ExtractY
    uu = c.ExtractU
    vv = c.ExtractV
    # ColorYUV(off_u, off_v), tweak(sat = sat_0): both clamp to 0..255
    uu = ou == 0 ? uu : uu.Expr("x " + s8_f(ou) + " + 0 max 255 min").s8_q()
    vv = ov == 0 ? vv : vv.Expr("x " + s8_f(ov) + " + 0 max 255 min").s8_q()
    uu = uu.s8_satF(sat_0)
    vv = vv.s8_satF(sat_0)
    if (gam_mac) {
        # to RGB 0..255 (ConvertToRGB: limited range, clamped; full: full range, nothing clipped for 0..255 input)
        kr = s8_kr(matrix)
        kb = s8_kb(matrix)
        kg = 1. - kr - kb
        pre = full ? "x 255 / YN^ y 128 - 255 / UN^ z 128 - 255 / VN^ " \
                   : "x 16 - 219 / YN^ y 128 - 224 / UN^ z 128 - 224 / VN^ "
        er = pre + "YN VN " + s8_f(2. * (1. - kr)) + " * + 255 * 0 max 255 min"
        eg = pre + "YN UN " + s8_f(2. * (1. - kb) * kb / kg) + " * - VN " + s8_f(2. * (1. - kr) * kr / kg) + " * - 255 * 0 max 255 min"
        eb = pre + "YN UN " + s8_f(2. * (1. - kb)) + " * + 255 * 0 max 255 min"
        rf = Expr(yy, uu, vv, er).s8_q()
        gf = Expr(yy, uu, vv, eg).s8_q()
        bf = Expr(yy, uu, vv, eb).s8_q()
        hh = c.Height
        if (Defined(ana)) {
            ay = ana.ExtractY
            au = ana.ExtractU
            av = ana.ExtractV
            au = ou == 0 ? au : au.Expr("x " + s8_f(ou) + " + 0 max 255 min").s8_q()
            av = ov == 0 ? av : av.Expr("x " + s8_f(ov) + " + 0 max 255 min").s8_q()
            au = au.s8_satF(sat_0)
            av = av.s8_satF(sat_0)
            tp = s8_rgb8(Expr(ay, au, av, er).s8_q(), Expr(ay, au, av, eg).s8_q(), Expr(ay, au, av, eb).s8_q(), "x 0.5 + floor")
        } else {
            tp = s8_rgb8(rf, gf, bf, "x 0.5 + floor")
        }
        tp = hd > 0 ? tp.Trim(hd, -1).Loop(hd) + tp.Trim(hd, 0) : tp
        tp = tl < c.FrameCount - 1 ? tp.Trim(0, -(tl + 1)) + tp.Trim(tl, -1).Loop(c.FrameCount - 1 - tl) : tp
        st = StackVertical(tp, s8_rgb8(rf, gf, bf, "x floor"), s8_rgb8(rf, gf, bf, "x floor 1 + 255 min"))
        st = st.GamMac(LockChan=lock_chan, Scale=scale, loTh=lo_th, hiTh=hi_th, RedMul=red, GrnMul=grn, BluMul=blu, verbosity=5, show=false, \
                       x=x, y=y, w=w, h=(h <= 0 ? h - 2 * hh : h))
        st = st.Curves(redPoints = redPoints, bluePoints = bluePoints).ConvertToPlanarRGB()
        t  = st.Crop(0, 0, 0, hh)
        lo = st.Crop(0, hh, 0, hh)
        hi = st.Crop(0, 2 * hh, 0, hh)
        ip = "z z floor - F^ x y x - F * +"
        rf = s8_q8 ? t.ExtractR.ConvertBits(32).Expr("x 255 *") : Expr(lo.ExtractR, hi.ExtractR, rf, ip, format = "Y32")
        gf = s8_q8 ? t.ExtractG.ConvertBits(32).Expr("x 255 *") : Expr(lo.ExtractG, hi.ExtractG, gf, ip, format = "Y32")
        bf = s8_q8 ? t.ExtractB.ConvertBits(32).Expr("x 255 *") : Expr(lo.ExtractB, hi.ExtractB, bf, ip, format = "Y32")
        re = defined(r_expr)
        ge = defined(g_expr)
        be = defined(b_expr)
        r2 = re ? Expr(rf, gf, bf, r_expr + " 0 max 255 min").s8_q() : rf
        g2 = ge ? Expr(rf, gf, bf, g_expr + " 0 max 255 min").s8_q() : gf
        b2 = be ? Expr(rf, gf, bf, b_expr + " 0 max 255 min").s8_q() : bf
        # back to YUV, BT.601 limited range (AdjustColor's ConvertToYV24)
        yy = Expr(r2, g2, b2, "x 0.299 * y 0.587 * + z 0.114 * + 219 * 255 / 16 +").s8_q()
        uu = Expr(r2, g2, b2, "x -0.168735892 * y -0.331264108 * + z 0.5 * + 224 * 255 / 128 +").s8_q()
        vv = Expr(r2, g2, b2, "x 0.5 * y -0.418687589 * + z -0.081312411 * + 224 * 255 / 128 +").s8_q()
    }
    uu = uu.s8_satF(sat)
    vv = vv.s8_satF(sat)
    return CombinePlanes(yy, uu, vv, planes = "YUV", source_planes = "YYY", pixel_type = "YUV444PS")
}

# tweak(sat, coring = false) on one chroma plane (Y32, 8-bit units): (u - 128) * sat + 128, clamped. s8_q8: as the plugin, which
# multiplies by round(sat * 4096) / 4096 and rounds down (on average 0.5 lower than exact)
function s8_satF(clip p, float sat)
{
    return sat == 1 ? p : s8_q8 ? p.Expr("x 128 - " + s8_f(Round(sat * 4096) / 4096.) + " * floor 128 + 0 max 255 min") \
                                : p.Expr("x 128 - " + s8_f(sat) + " * 128 + 0 max 255 min")
}

# expr(c.extractY, c.extractU, c.extractV, ex_y, ex_u, ex_v, format = "YUV444P8") of the colour blocks, on YUV444PS: every plane's
# expression reads x = Y, y = U, z = V; 8-bit units, clamped to 0..255 as the 8-bit output was
function s8_exprCF(clip c, string ey, string eu, string ev)
{
    r = Expr(c.ExtractY, c.ExtractU, c.ExtractV, ey + " 0 max 255 min", eu + " 0 max 255 min", ev + " 0 max 255 min", format = "YUV444PS")
    return s8_q8 ? r.Expr("x 0.5 + floor", "x 0.5 + floor", "x 0.5 + floor") : r
}

# levels of the AutoLevels plugin on a YUV clip, for YUV444PS in 8-bit units: luma as s8_levelsF, chroma (u - 128) * gain + 128 with
# the luma's gain, clamped (plugin: 128 + trunc((u - 128) * gain + 0.5), measured 2026-12-23)
function s8_levelsChromaEx(string g)
{
    return s8_q8 ? "x 128 - " + g + " * 0.5 + trunc 128 + 0 max 255 min" : "x 128 - " + g + " * 128 + 0 max 255 min"
}
function s8_levelsCF(clip c, int "input_low", int "output_low", int "input_high", int "output_high")
{
    il = Default(input_low, 0)
    ol = Default(output_low, 0)
    ih = Default(input_high, 255)
    oh = Default(output_high, 255)
    g  = s8_f(Float(oh - ol) / (ih - il))
    ey = "x " + String(il) + " max " + String(ih) + " min " + String(il) + " - " + String(oh - ol) + " * " + String(ih - il) + " / " + String(ol) + " +"
    ec = s8_levelsChromaEx(g)
    r  = Expr(c, ey, ec, ec)
    return s8_q8 ? r.Expr("x 0.5 + floor", "x", "x") : r
}

# = autolevels(filterRadius, ignore_low, ignore_high, border_l, border_r, gamma) of the AutoLevels plugin on a YUV clip (no scene
# detection: a clip is one scene), for YUV444PS in 8-bit units: luma as s8_autoLevelsF (points from the luma rounded to 8 bit,
# without border_l / border_r columns), chroma scaled around 128 with the same gain (as s8_levelsCF). gamma (plugin, measured
# 2026-12-23 on a ramp): luma = 16 + 219 * t ^ (1 / gamma), t = (x - low) / (high - low) clipped to 0..1; chroma does not change
function s8_autoLevelsCF(clip c, int "filterRadius", float "ignore_low", float "ignore_high", int "border_l", int "border_r", \
                         float "gamma", int "head", int "tail", bool "clamp")
{
    hd = Default(head, 0)    # head / tail / clamp as in s8_autoLevelsF
    tl = Default(tail, c.FrameCount - 1)
    c0 = Default(clamp, false) ? hd : 0
    c1 = Default(clamp, false) ? tl : c.FrameCount - 1
    gm = Default(gamma, 1.)
    r  = Default(filterRadius, 0)
    il = String(Default(ignore_low, 0.003) * 100., "%.6f")
    ih = String(Default(ignore_high, 0.003) * 100., "%.6f")
    bl = Default(border_l, 0)
    br = Default(border_r, 0)
    global s8_al_count = s8_al_count + 1
    g  = "s8_al" + String(s8_al_count)
    Eval("global " + g + " = c.ExtractY.Crop(" + String(bl) + ", 0, " + String(-br) + ", 0).Expr(" + chr(34) + "x 0.5 + floor" + chr(34) + \
         ", format = " + chr(34) + "Y8" + chr(34) + ")")
    nl = chr(10)
    q  = chr(34)
    v  = g + "_"
    s  = v + "cf = min(max(current_frame, " + String(hd) + "), " + String(tl) + ")" + nl + v + "src = last" + nl + \
         v + "n0 = max(" + String(c0) + ", " + v + "cf - " + String(r) + ")" + nl + \
         v + "n1 = min(" + String(c1) + ", " + v + "cf + " + String(r) + ")" + nl + \
         v + "lo = 0." + nl + v + "hi = 0." + nl + \
         "for (" + v + "k = " + v + "n0, " + v + "n1) {" + nl + \
         "    " + v + "lo = " + v + "lo + YPlaneMin(" + g + ".Trim(" + v + "k, -1), " + il + ")" + nl + \
         "    " + v + "hi = " + v + "hi + YPlaneMax(" + g + ".Trim(" + v + "k, -1), " + ih + ")" + nl + \
         "}" + nl + \
         v + "lo = " + v + "lo / (" + v + "n1 - " + v + "n0 + 1)" + nl + \
         v + "hi = " + v + "hi / (" + v + "n1 - " + v + "n0 + 1)" + nl + \
         v + "lo = s8_q8 ? Round(" + v + "lo) : " + v + "lo" + nl + \
         v + "hi = s8_q8 ? Round(" + v + "hi) : " + v + "hi" + nl + \
         v + "g = String(219. / max(" + v + "hi - " + v + "lo, 1.), " + q + "%.9f" + q + ")" + nl + \
         v + "c = s8_levelsChromaEx(" + v + "g)" + nl + \
         (gm == 1. ? \
         "Expr(" + v + "src, " + q + "x " + q + " + String(" + v + "lo, " + q + "%.6f" + q + ") + " + q + " - " + q + " + " + v + "g + " + q + \
         " * 16 + 16 max 235 min" + q + ", " + v + "c, " + v + "c)" : \
         "Expr(" + v + "src, " + q + "x " + q + " + String(" + v + "lo, " + q + "%.6f" + q + ") + " + q + " - " + q + " + " + v + "g + " + q + \
         " * 219 / 0 max 1 min " + s8_f(1. / gm) + " pow 219 * 16 +" + q + ", " + v + "c, " + v + "c)")
    r2 = ScriptClip(c, s, local = true)
    return s8_q8 ? r2.Expr("x 0.5 + floor", "x", "x") : r2
}

# Black-level match at a colour clip start ("cb", user 2026-12-29 after tests\2026-12-29-start-black, JOB 29 B; with head + clamp in
# AdjustColorF / s8_autoLevelsCF), for YUV444PS in 8-bit units, after s8_autoLevelsCF. A start levelled by the master's deflicker
# matches its anchor in the tile means only; its low point can still sit below or above the following frames'. On frames 0 .. last
# the frame's pct % luma point p (of the luma rounded to 8 bit, as s8_autoLevelsCF measures) goes to ref: the mean pct % point of the
# clip's following frames, measured once on the clip's chain and written into the block as a number. A toe: luma >= knee unchanged,
# p -> ref, linear in between; below p shifted by ref - p; clamped to 16 .. 235. Chroma unchanged, other frames unchanged. Same output
# as the test's sb_blackMatchCF(c, last, ref0, ref1) when ref is its mean of frames ref0 .. ref1 (synthetic check, JOB 31).
function s8_blackMatchCF(clip c, int last, float ref, float "pct", float "knee")
{
    pc = String(Default(pct, 2.0), "%.6f")
    kn = Default(knee, 100.)
    global s8_al_count = s8_al_count + 1
    g  = "s8_bm" + String(s8_al_count)
    Eval("global " + g + " = c.ExtractY.Expr(" + chr(34) + "x 0.5 + floor" + chr(34) + ", format = " + chr(34) + "Y8" + chr(34) + ")")
    nl = chr(10)
    q  = chr(34)
    v  = g + "_"
    # ScriptClip rules as in s8_autoLevelsF: current_frame and last kept first, the frame read with Trim(k, -1), names per instance
    s  = v + "cf = current_frame" + nl + v + "src = last" + nl + \
         v + "p = Float(YPlaneMin(" + g + ".Trim(" + v + "cf, -1), " + pc + "))" + nl + \
         v + "kn = max(" + String(kn) + ", " + v + "p + 1.)" + nl + \
         v + "P = String(" + v + "p, " + q + "%.6f" + q + ")" + nl + \
         v + "R = " + q + String(ref, "%.6f") + q + nl + \
         v + "K = String(" + v + "kn, " + q + "%.6f" + q + ")" + nl + \
         v + "ey = " + q + "x " + q + " + " + v + "P + " + q + " <= x " + q + " + " + v + "R + " + q + " " + q + " + " + v + "P + " + q + " - + x " + q + \
         " + " + v + "K + " + q + " >= x " + q + " + " + v + "R + " + q + " x " + q + " + " + v + "P + " + q + " - " + q + " + " + v + "K + " + q + " " + q + \
         " + " + v + "R + " + q + " - * " + q + " + " + v + "K + " + q + " " + q + " + " + v + "P + " + q + " - / + ? ? 16 max 235 min" + q + nl + \
         v + "cf <= " + String(last) + " ? Expr(" + v + "src, " + v + "ey, " + q + "x" + q + ", " + q + "x" + q + ") : " + v + "src"
    return ScriptClip(c, s, local = true)
}

# colorYUV(off_u, off_v) on YUV444PS in 8-bit units (clamped as in 8 bit)
function s8_offsetUVF(clip c, float "off_u", float "off_v")
{
    ou = Default(off_u, 0)
    ov = Default(off_v, 0)
    return Expr(c, "x", "x " + s8_f(ou) + " + 0 max 255 min", "x " + s8_f(ov) + " + 0 max 255 min")
}

# ConvertYUVMatrix for YUV444PS in 8-bit units (same expressions; s8_q8: rounded as the 8-bit version)
function ConvertYUVMatrixF(clip c, string from, string to)
{
    Assert(c.PixelType == "YUV444PS", "ConvertYUVMatrixF: input must be YUV444PS in 8-bit units")
    kr  = s8_kr(from)
    kb  = s8_kb(from)
    kg  = 1. - kr - kb
    kr2 = s8_kr(to)
    kb2 = s8_kb(to)
    kg2 = 1. - kr2 - kb2
    a   = 2. * (1. - kr)
    b   = 2. * (1. - kb)
    a2  = 2. * (1. - kr2)
    b2  = 2. * (1. - kb2)
    sy  = s8_full(from) ? 255. : 219.
    oy  = s8_full(from) ? 0. : 16.
    sc  = s8_full(from) ? 255. : 224.
    pre = "x " + s8_f(oy) + " - " + s8_f(sy) + " / YN^ y 128 - " + s8_f(sc) + " / UN^ z 128 - " + s8_f(sc) + " / VN^ "
    cyu = b * (kb2 - kg2 * kb / kg)
    cyv = a * (kr2 - kg2 * kr / kg)
    ty  = "YN UN " + s8_f(cyu) + " * + VN " + s8_f(cyv) + " * + "
    tu  = "UN " + s8_f((b - cyu) / b2) + " * VN " + s8_f(cyv / b2) + " * - "
    tv  = "VN " + s8_f((a - cyv) / a2) + " * UN " + s8_f(cyu / a2) + " * - "
    sy2 = s8_full(to) ? 255. : 219.
    oy2 = s8_full(to) ? 0. : 16.
    sc2 = s8_full(to) ? 255. : 224.
    r = Expr(c.ExtractY, c.ExtractU, c.ExtractV, pre + ty + s8_f(sy2) + " * " + s8_f(oy2) + " +", pre + tu + s8_f(sc2) + " * 128 +", \
             pre + tv + s8_f(sc2) + " * 128 +", format = "YUV444PS")
    return s8_q8 ? r.Expr("x 0.5 + floor 0 max 255 min", "x 0.5 + floor 0 max 255 min", "x 0.5 + floor 0 max 255 min") : r
}

# YUV444PS in 8-bit units -> YV24: through 16 bit (x * 256) with ordered dither on every plane (s8_q8: rounded)
function s8_toYUV8(clip c)
{
    c16 = Expr(c, "x 256 *", "x 256 *", "x 256 *", format = "YUV444P16").propSet("_ColorRange", 1)
    return c16.ConvertBits(8, dither = s8_q8 ? -1 : 0)
}
