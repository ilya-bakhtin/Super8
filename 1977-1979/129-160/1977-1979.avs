SetFilterMTMode("DEFAULT_MT_MODE", 2)
SetFilterMTMode("SVSuper",1)
SetFilterMTMode("SVAnalyse",1)
SetFilterMTMode("SVSmoothFps",1)
SetFilterMTMode("MaskUpdate", MT_SERIALIZED)

import("..\s8_functions.avs")
import("..\deflick_overlapped.avs")

#global s8_preview = "v129"    # preview with this master opened by itself: build only this clip ("all" = every clip; s8_want)

v0 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\11214 Bakhtin 02 S8.720p.mov")
v0 = v0.assumefps(18)
#return v0

scan1 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\1 cast.Res2K43.Aspect43In43.Speed18Fps.mov")
scan1 = scan1.assumefps(18)
scan2 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\2 cast.Res2K43.Aspect43In43.Speed18Fps.mov")
scan2 = scan2.assumefps(18)
scan1 = scan1.trim(0, scan1.frameCount - 2) + scan2.trim(108, 0)

last = scan1
assumefps(18)

full = last
full = full.deblockJpeg()

crop(56, 94, -100, -98)

w = width
h = height
w = w*900/h
h = 900
gaussResize(w, h)
#return last.autolevels(filterRadius=0, border_l = 100, ignore_high=0.003).histogram("levels").Prefetch

# 69,   139,   174,  213,  237,  300,  320,  366,  387,  425,  455,  476,  616,  669,  969,  984, 1227, 1335, 1377, 1464, #20 
#skip (2478, 2482)
# 1678, 1790, 1936, 2011, 2090, 2133, 2157, 2223, 2276, 2295, 2312, 2368, 2430, 2478, 2483, 2540, 2607, 2635, 2703, 2748, #40
#skip (3387, 3398)
# 2777, 2846, 2861, 2938, 2952, 2964, 3025, 3109, 3163, 3200, 3240, 3272, 3296, 3313, 3322, 3349, 3387, 3399, 3543, 3561, #60
# 3570, 3853, 3870, 3878, 3889, 4215, 4227, 4240, 4245, 4364, 4379, 4401, 4525, 4604, 4611, 4714, 4774, 4807, 4838, 4873, #80
# 4889, 4901, 4909, 4916, 4920, 4924, 4931, 4951, 4961, 4968, 4971, 4989, 5023, 5032, 5075, 5092, 5116, 5136, 5148, 5153, #100
# 5160, 5248, 5368, 5399, 5411, 5445, 5468, 5477, 5500, 5539, 5573, 5589, 5691, 5722, 5770, 5785, 5825, 5851, 5860, 5911, #120
# 5937, 5961, 5987, 6049, 6200, 6305, 6369, 6396, 6429, 6484, 6544, 6577, 6613, 6680, 6798, 6892, 7033, 7120, 7330, 7391, #140
# 7522, 7566, 7589, 7614, 7673, 7722, 7771, 7793, 7829, 7976, 8033, 8047, 8155, 8270, 8280, 8312, 8349, 8377, 8395, 8435, #160
# 8443, 8452, 8478, 8502, 8516, 8531, 8564, 8582, 8614, 8619, 8625, 8640, 8653, 8720, 8746, 8792, 8798, 8834, 8887, 8936, #180

global src = last
#return last.autolevels(minRng=0, filterRadius=0, border_l = 200, border_t = 100, border_r = 200, border_b = 100, ignore_low = 0.03).colorYUV(autowhite=true, autogain=true)
#return full

left = 56
top = 94
right = -104
bot = -100
lo = left
ro = right
to = top
bo = bot


function deScratchMask(clip c, string "mask_file", int "x", int "dw_l", int "dh_t", bool "do_crop")
{
    x = default(x, 340)
    mask_file = default(mask_file, "..\mask1.png")
    dw_l = default(dw_l, 0)
    dh_t = default(dh_t, 0)
    do_crop = default(do_crop, true)

    mask = imageSource(mask_file, end = c.frameCount - 1, fps = 18).convertToYV24
    mask = mask.levels(16, 1, 235, 0, 255, coring=false)
    mask = mask.crop(dw_l, dh_t, 0, 0)

    b = c.crop(x, 0, mask.width, mask.height).extractY.convertToYV24
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    if (do_crop)
    {
          b_r = b.crop(730, 0, 0, 0)
          b = b.crop(0, 0, 730, 0)
    }
    b = b.turnLeft
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnRight
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnLeft
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnRight
    b = b.colorYUV(off_y = -4)
    if (do_crop)
    {
          b = b.stackHorizontal(b_r)
    }
    c = c.deScratchBlock(in_mask = mask, in_block = b, x = x, w = mask.width, h = mask.height, blurlen = 6, maxangle = 45., slope = false)

    return c
}

function deScratchMask2(clip c, string "mask_file", int "x", int "maxwidth", int "blurlen")
{
    x = default(x, 1390)
    mask_file = default(mask_file, "..\mask7.png")
    maxwidth = default(maxwidth, 15)
    blurlen = default(blurlen, 6)

    mask = imageSource(mask_file, end = c.frameCount - 1, fps = 18).convertToYV24
    mask = mask.levels(16, 1, 235, 0, 255, coring=false)

    b = c.crop(x, c.height - mask.height, mask.width, mask.height).extractY.convertToYV24

    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnRight
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnLeft
    b = b.colorYUV(off_y = -2)
    c = c.deScratchBlock(in_mask = mask, in_block = b, x = x, w = mask.width, y = c.height - mask.height, h = mask.height, blurlen = 6, maxangle = 45., slope = false)

    return c
}

function solid_mask(clip c, int "x", int "r", int "fx", float "fy")
{
    x = default(x, c.width / 2)
    r = default(r, 40)
    fx = default(fx, 1)
    fy = default(fy, 0)

    x_s = Format("{}", x)
    r_s = Format("{}", r)
    fx_s = Format("{}", fx)
    fy_s = Format("{}", fy)

#    exp = "sx x - dup x^ sy fy * - dup * fx * sy sy * + r r * < 255 0 ?"
#                      1          1 
    exp = x_s + " mx^ " + r_s + " rr^ sx mx - sy " + fy_s + " * - dup * " + fx_s + " * sy sy * + rr rr * < 255 0 ?"
    return c.trim(0, -1).extractY.expr(exp).convertToYV24
}

if (s8_want("v129")) {
v129 = full.trim(6484, 6543)
v129 = v129.crop(left + 70, top + 10, right + 70, bot + 10)
v129 = v129.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v129.trim(2, 0)
v129 = v129.deScratchMask2(x = 1380, maxwidth = 15, blurlen = 6)
#return v129.histogram.prefetch
#return v129.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v130")) {
v130 = full.trim(6544, 6576)
v130 = v130.crop(left + 70, top + 10, right + 70, bot + 10)
v130 = v130.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v130.trim(2, 0)
v130 = v130.trim(0, 2).colorYUV(gain_y = -20) +\
       v130.trim(3, 0)
v130 = v130.deScratchMask2(x = 1380, maxwidth = 15, blurlen = 6)
v130 = v130.propCopy(full.trim(6544, 6576))  # colorYUV on frame 0 sets _ColorRange = 1
#return v130.histogram.prefetch
#return v130.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v131")) {
v131 = full.trim(6577, 6612)
v131 = v131.crop(left + 70, top + 10, right + 70, bot + 10)
v131 = v131.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v131.trim(2, 0)
v131 = v131.deScratchMask2(x = 1380, maxwidth = 15, blurlen = 6)
#return v131.histogram.prefetch
#return v131.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v132")) {
v132 = full.trim(6613, 6679)
v132 = v132.crop(left + 70, top - 20, right + 70, bot - 20)
#v132.trim(0, -1).autolevels(ignore_high = 0.0003).colorYUV(off_y = -40, gain_y = -40) +
v132 = \
       v132.trim(1, -1).colorYUV(gain_y = -88) +\
       v132.trim(2, -1).colorYUV(gain_y = -70) +\
       v132.trim(3, -1).colorYUV(gain_y = -48) +\
       v132.trim(4, -1).colorYUV(gain_y = -36) +\
       v132.trim(5, -1).colorYUV(gain_y = -32) +\
       v132.trim(6, -1).colorYUV(gain_y = -24) +\
       v132.trim(7, -1).colorYUV(gain_y = -18) +\
       v132.trim(8, -1).colorYUV(gain_y = -8) +\
       v132.trim(9, 10).colorYUV(gain_y = -6) +\
       v132.trim(11, -1).colorYUV(gain_y = -4) +\
       v132.trim(12, 0)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): frame 0 darker: levelled backwards from 1 (reversed Fwd, toward_darkest = false)
v132 = v132.trim(0, 1).Reverse().deflickOverlappedFwd(step = 200, toward_darkest = false, right2left = false).Reverse() +\
       v132.trim(2, 0)
v132 = v132.assumeFPS(24)
v132 = v132.propCopy(full.trim(6613, 6679))  # colorYUV on frame 0 sets _ColorRange = 1
#return v132.histogram.prefetch
#return v132.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v133")) {
v133 = full.trim(6680, 6797)
v0o = v0
v0 = v0.trim(6797, -1)
v0 = v0.crop(160, 4, -160, -4)
v0 = v0.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 255, autolevel = false)
v0 = v0.colorYUV(off_u = 4, off_v = -4)
v133 = v133.trim(0, 91).crop(left + 70, top - 20, right + 70, bot - 20) +\
       v133.trim(92, 94).crop(left + 70, top - 30, right + 70, bot - 30) +\
       v133.trim(95, -1).crop(left + 70, top - 60, right + 70, bot - 60) +\
       v133.trim(96, 97).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v133.trim(98, 113).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v133.trim(114, -1).crop(left + 70, top - 90, right + 70, bot - 90) +\
       v133.trim(115, 0).crop(left + 70, top - 40, right + 70, bot - 40)
v133 = v133.trim(0, 96) +\
       v133.trim(97, -1).spline64Resize(v133.width, v133.height, 0, -80, v133.width, v133.height) +\
       v133.trim(98, 0)
v0 = v0.spline64resize(v133.width, v133.height, -30, -10, v0.width + 70, v0.height + 20)
v133 = v133.trim(0, 96) + v0 + v133.trim(97, 0)
v133 = v133.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v133.trim(2, 0)
v133 = v133.assumeFPS(16)
v0 = v0o
#return v133.histogram.prefetch
#return v133.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v134")) {
v134 = full.trim(6798, 6891)
v134 = v134.trim(0, 2).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(3, -1).crop(left + 70, top - 50, right + 70, bot - 50) +\
       v134.trim(4, -1).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v134.trim(5, 10).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(11, -1).crop(left + 70, top - 60, right + 70, bot - 60) +\
       v134.trim(12, 13).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(14, 15).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v134.trim(16, -1).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(17, -1).crop(left + 70, top - 50, right + 70, bot - 50) +\
       v134.trim(18, 23).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(24, 25).crop(left + 70, top - 70, right + 70, bot - 70) +\
       v134.trim(26, 66).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v134.trim(67, 69).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v134.trim(70, -1).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v134.trim(71, 0).crop(left + 70, top - 40, right + 70, bot - 40)
v134 = v134.trim(0, 3) +\
       v134.trim(4, -1).spline64Resize(v134.width, v134.height, 0, -60, v134.width, v134.height) +\
       v134.trim(5, 13) +\
       v134.trim(14, 15).spline64Resize(v134.width, v134.height, 0, -30, v134.width, v134.height) +\
       v134.trim(16, 66) +\
       v134.trim(67, -1).spline64Resize(v134.width, v134.height, 0, -50, v134.width, v134.height) +\
       v134.trim(68, -1).spline64Resize(v134.width, v134.height, 0, -98, v134.width, v134.height) +\
       v134.trim(69, -1).spline64Resize(v134.width, v134.height, 0, -60, v134.width, v134.height) +\
       v134.trim(70, 0)
v134 = v134.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v134 = v134.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v134.trim(2, 0)
v134 = v134.assumeFPS(18)
v134 = v134.propCopy(full.trim(6798, 6891))  # autolevels on the whole clip drops the frame props
#return v134.histogram.prefetch
#return v134.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v135")) {
v135 = full.trim(6892, 7032)
v135 = v135.trim(0, -1).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v135.trim(1, -1).crop(left + 70, top - 70, right + 70, bot - 70) +\
       v135.trim(2, -1).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v135.trim(3, -1).crop(left + 70, top - 50, right + 70, bot - 50) +\
       v135.trim(4, -1).crop(left + 70, top - 70, right + 70, bot - 70) +\
       v135.trim(5, -1).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v135.trim(6, -1).crop(left + 70, top - 70, right + 70, bot - 70) +\
       v135.trim(7, -1).crop(left + 70, top - 84, right + 70, bot - 84) +\
       v135.trim(8, 12).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v135.trim(13, -1).crop(left + 70, top - 80, right + 70, bot - 80) +\
       v135.trim(14, -1).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v135.trim(15, -1).crop(left + 70, top - 60, right + 70, bot - 60) +\
       v135.trim(16, -1).crop(left + 70, top - 50, right + 70, bot - 50) +\
       v135.trim(17, 21).crop(left + 70, top - 40, right + 70, bot - 40) +\
       v135.trim(22, -1).crop(left + 70, top - 90, right + 70, bot - 90) +\
       v135.trim(23, -1).crop(left + 70, top - 60, right + 70, bot - 60) +\
       v135.trim(24, -1).crop(left + 70, top - 10, right + 70, bot - 10) +\
       v135.trim(25, 53).crop(left + 70, top - 0, right + 70, bot - 0) +\
       v135.trim(54, -1).crop(left + 70, top - 10, right + 70, bot - 10) +\
       v135.trim(55, -1).crop(left + 70, top - 20, right + 70, bot - 20) +\
       v135.trim(56, 70).crop(left + 70, top - 0, right + 70, bot - 0) +\
       v135.trim(71, -1).crop(left + 70, top + 10, right + 70, bot + 10) +\
       v135.trim(72, -1).crop(left + 70, top + 20, right + 70, bot + 20) +\
       v135.trim(73, -1).crop(left + 70, top + 10, right + 70, bot + 10) +\
       v135.trim(74, -1).crop(left + 70, top + 30, right + 70, bot + 30) +\
       v135.trim(75, -1).crop(left + 70, top - 0, right + 70, bot - 0) +\
       v135.trim(76, -1).crop(left + 70, top - 70, right + 70, bot - 70) +\
       v135.trim(77, 78).crop(left + 70, top - 94, right + 70, bot - 94) +\
       v135.trim(79, 80).crop(left + 70, top - 60, right + 70, bot - 60) +\
       v135.trim(81, -1).crop(left + 70, top - 20, right + 70, bot - 20) +\
       v135.trim(82, 83).crop(left + 70, top - 0, right + 70, bot - 0) +\
       v135.trim(84, 87).crop(left + 70, top - 20, right + 70, bot - 20) +\
       v135.trim(88, 89).crop(left + 70, top - 0, right + 70, bot - 0) +\
       v135.trim(90, 119).crop(left + 70, top - 20, right + 70, bot - 20) +\
       v135.trim(120, 129).crop(left + 70, top + 10, right + 70, bot + 10) +\
       v135.trim(130, -1).crop(left + 70, top + 10, right + 70, bot + 10) +\
       v135.trim(131, -1).crop(left + 70, top + 30, right + 70, bot + 30) +\
       v135.trim(132, -1).crop(left + 70, top + 20, right + 70, bot + 20) +\
       v135.trim(133, 0).crop(left + 70, top - 0, right + 70, bot - 0)
v135 = v135.trim(0, 1) +\
       v135.trim(2, -1).spline64Resize(v135.width, v135.height, 0, -40, v135.width, v135.height) +\
       v135.trim(3, 4) +\
       v135.trim(5, -1).spline64Resize(v135.width, v135.height, 0, -50, v135.width, v135.height) +\
       v135.trim(6, 7) +\
       v135.trim(8, 11).spline64Resize(v135.width, v135.height, 0, -30, v135.width, v135.height) +\
       v135.trim(12, 76) +\
       v135.trim(77, -1).spline64Resize(v135.width, v135.height, 0, -10, v135.width, v135.height) +\
       v135.trim(78, -1).spline64Resize(v135.width, v135.height, 0, -30, v135.width, v135.height) +\
       v135.trim(79, 0)
#v135 = v135.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v135.trim(2, 0)
v135 = v135.trim(0, -1).colorYUV(gain_y = -50) +\
       v135.trim(1, -1).colorYUV(gain_y = -20) +\
       v135.trim(2, -1).colorYUV(gain_y = -20) +\
       v135.trim(3, -1).colorYUV(gain_y = -10) +\
       v135.trim(4, 0)
v135 = v135.trim(0, v135.frameCount - 3) +\
       v135.trim(v135.frameCount - 2, 0).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false)
v135 = v135.assumeFPS(12)
v135 = v135.propCopy(full.trim(6892, 7032))  # colorYUV on frame 0 sets _ColorRange = 1
#return v135.histogram.prefetch
#return v135.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v136")) {
v136 = full.trim(7033, 7119)
v136 = v136.crop(left + 60, top + 10, right + 60, bot + 10)
#v136 = v136.trim(0, 4).deflickOverlapped(step = 100, radius = 4, toward_darkest = true, right2left = false) +\
#       v136.trim(5, 0)
v136 = v136.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v136.trim(5, 0)
v136 = v136.assumeFPS(12)
#return v136.histogram.prefetch
#return v136.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v137")) {
v137 = full.trim(7120, 7329)
v137 = v137.crop(left + 60, top + 10, right + 60, bot + 10)
v137 = v137.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v137.trim(2, 0)
#v137 = v137.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v137.trim(5, 0)
v137 = v137.assumeFPS(16)
#return v137.histogram.prefetch
#return v137.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v138")) {
v138 = full.trim(7330, 7390)
v138 = v138.crop(left + 60, top + 10, right + 60, bot + 10)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-3 (camera start, anchor 3)
v138 = v138.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v138.trim(4, 0)
#v138 = v138.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v138.trim(5, 0)
v138 = v138.assumeFPS(16)
#return v138.histogram.prefetch
#return v138.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v139")) {
v139 = full.trim(7391, 7521)
v139 = v139.crop(left + 60, top + 10, right + 60, bot + 10)
v139 = v139.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v139 = v139.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v139.trim(2, 0)
#v139 = v139.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v139.trim(5, 0)
v139 = v139.assumeFPS(16)
v139 = v139.propCopy(full.trim(7391, 7521))  # autolevels on the whole clip drops the frame props
#return v139.histogram.prefetch
#return v139.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v140")) {
v140 = full.trim(7522, 7565)
v140 = v140.crop(left + 60, top + 10, right + 60, bot + 10)
#v140 = v140.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-4 (camera start, anchor 4)
v140 = v140.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v140.trim(5, 0)
#v140 = v140.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v140.trim(5, 0)
#v140 = v140.assumeFPS(16)
#return v140.histogram.prefetch
#return v140.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v141")) {
v141 = full.trim(7566, 7588)
v141 = v141.crop(left + 60, top + 10, right + 60, bot + 10)
#v141 = v141.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-4 (camera start, anchor 4)
v141 = v141.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v141.trim(5, 0)
#v141 = v141.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v141.trim(5, 0)
#v141 = v141.assumeFPS(16)
#return v141.histogram.prefetch
#return v141.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v142")) {
v142 = full.trim(7589, 7613)
v142 = v142.crop(left + 60, top + 10, right + 60, bot + 10)
#v142 = v142.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v142 = v142.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v142.trim(2, 0)
#v142 = v142.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v142.trim(5, 0)
#v142 = v142.assumeFPS(16)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Fwd 23-end (camera stop: last frame brighter, anchor 23)
v142 = v142.trim(0, 22) + v142.trim(23, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v142.histogram.prefetch
#return v142.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v143")) {
v143 = full.trim(7614, 7672)
v143 = v143.crop(left + 60, top + 10, right + 60, bot + 10)
#v143 = v143.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v143 = v143.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v143.trim(2, 0)
v143 = v143.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v143.trim(4, 0)
#v143 = v143.assumeFPS(16)
#return v143.histogram.prefetch
#return v143.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v144")) {
v144 = full.trim(7673, 7721)
v144 = v144.crop(left + 60, top + 10, right + 60, bot + 10)
#v144 = v144.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v144 = v144.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v144.trim(2, 0)
#v144 = v144.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v144.trim(4, 0)
#v144 = v144.assumeFPS(16)
#return v144.histogram.prefetch
#return v144.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v145")) {
v145 = full.trim(7722, 7770)
v145 = v145.crop(left + 60, top + 10, right + 60, bot + 10)
#v145 = v145.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v145 = v145.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
       v145.trim(2, 0)
#v145 = v145.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v145.trim(4, 0)
#v145 = v145.assumeFPS(16)
#return v145.histogram.prefetch
#return v145.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v146")) {
v146 = full.trim(7771, 7792)
v146 = v146.crop(left + 60, top + 10, right + 60, bot + 10)
#v146 = v146.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-4 (camera start, anchor 4)
v146 = v146.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v146.trim(5, 0)
#v146 = v146.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v146.trim(4, 0)
#v146 = v146.assumeFPS(16)
#return v146.histogram.prefetch
#return v146.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v147")) {
v147 = full.trim(7793, 7828)
v147 = v147.crop(left + 60, top + 10, right + 60, bot + 10)
#v147 = v147.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v147 = v147.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v147.trim(2, 0)
v147 = v147.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v147.trim(4, 0)
#v147 = v147.assumeFPS(16)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Fwd 34-end (camera stop: last frame brighter, anchor 34)
v147 = v147.trim(0, 33) + v147.trim(34, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v147.histogram.prefetch
#return v147.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v148")) {
v148 = full.trim(7829, 7975)
v148 = v148.crop(left + 60, top + 10, right + 60, bot + 10)
#v148 = v148.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v148 = v148.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v148.trim(2, 0)
v148 = v148.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v148.trim(4, 0)
#v148 = v148.assumeFPS(16)
#return v148.histogram.prefetch
#return v148.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v149")) {
v149 = full.trim(7976, 8032)
v149 = v149.crop(left + 60, top + 10, right + 60, bot + 10)
#v149 = v149.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v149 = v149.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v149.trim(2, 0)
v149 = v149.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v149.trim(4, 0)
#v149 = v149.assumeFPS(16)
#return v149.histogram.prefetch
#return v149.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v150")) {
v150 = full.trim(8033, 8046)
v150 = v150.crop(left + 60, top + 10, right + 60, bot + 10)
#v150 = v150.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-2 (camera start, anchor 2)
v150 = v150.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v150.trim(3, 0)
#v150 = v150.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v150.trim(4, 0)
#v150 = v150.assumeFPS(16)
#return v150.histogram.prefetch
#return v150.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v151")) {
v151 = full.trim(8048, 8154)
v151 = v151.crop(left + 60, top + 10, right + 60, bot + 10)
#v151 = v151.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v151 = v151.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v151.trim(2, 0)
v151 = v151.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v151.trim(3, 0)
#v151 = v151.assumeFPS(16)
#return v151.histogram.prefetch
#return v151.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v152")) {
v152 = full.trim(8155, 8269)
v152 = v152.crop(left + 60, top + 10, right + 60, bot + 10)
#v152 = v152.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v152 = v152.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v152.trim(2, 0)
v152 = v152.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v152.trim(3, 0)
#v152 = v152.assumeFPS(16)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): frames 3-4 between 2 and 5 (dip): levelled from 2 (Fwd) and from 5 (reversed Fwd), merged as a ramp
v152fw = v152.trim(2, 5).deflickOverlappedFwd(step = 200, toward_darkest = false, right2left = false)
v152bw = v152.trim(2, 5).Reverse().deflickOverlappedFwd(step = 200, toward_darkest = false, right2left = false).Reverse()
v152 = v152.trim(0, 2) + Merge(v152bw.trim(1, -1), v152fw.trim(1, -1), 0.6667) + Merge(v152bw.trim(2, -1), v152fw.trim(2, -1), 0.3333) + v152.trim(5, 0)
#return v152.histogram.prefetch
#return v152.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v153")) {
v153 = full.trim(8270, 8279)
v153 = v153.crop(left + 60, top + 10, right + 60, bot + 10)
#v153 = v153.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v153 = v153.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v153.trim(2, 0)
v153 = v153.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v153.trim(3, 0)
#v153 = v153.assumeFPS(16)
#return v153.histogram.prefetch
#return v153.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v154")) {
v154 = full.trim(8280, 8311)
v154 = v154.crop(left + 60, top + 10, right + 60, bot + 10)
#v154 = v154.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-2 (camera start, anchor 2)
v154 = v154.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v154.trim(3, 0)
#v154 = v154.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v154.trim(3, 0)
#v154 = v154.assumeFPS(16)
#return v154.histogram.prefetch
#return v154.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v155")) {
v155 = full.trim(8312, 8348)
v155 = v155.crop(left + 60, top + 10, right + 60, bot + 10)
#v155 = v155.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v155 = v155.trim(0, -1).colorYUV(gain_Y = -40) +\
#       v155.trim(1, 0)
#v155 = v155.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v155.trim(2, 0)
#v155 = v155.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v155.trim(3, 0)
#v155 = v155.assumeFPS(16)
#return v155.histogram.prefetch
#return v155.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v156")) {
v156 = full.trim(8349, 8376)
v156 = v156.crop(left + 60, top + 10, right + 60, bot + 10)
#v156 = v156.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v156 = v156.trim(0, -1).colorYUV(gain_Y = -40) +\
#       v156.trim(1, 0)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-3 (camera start, anchor 3)
v156 = v156.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v156.trim(4, 0)
#v156 = v156.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v156.trim(3, 0)
#v156 = v156.assumeFPS(16)
#return v156.histogram.prefetch
#return v156.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v157")) {
v157 = full.trim(8377, 8394)
v157 = v157.crop(left + 60, top + 10, right + 60, bot + 10)
#v157 = v157.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v157 = v157.trim(0, -1).colorYUV(gain_Y = -40) +\
#       v157.trim(1, 0)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-3 (camera start, anchor 3)
v157 = v157.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v157.trim(4, 0)
#v157 = v157.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v157.trim(3, 0)
#v157 = v157.assumeFPS(16)
#return v157.histogram.prefetch
#return v157.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v158")) {
v158 = full.trim(8395, 8434)
v158 = v158.crop(left + 60, top + 10, right + 60, bot + 10)
#v158 = v158.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v158 = v158.trim(0, -1).colorYUV(gain_Y = -40) +\
#       v158.trim(1, 0)
#v158 = v158.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v158.trim(2, 0)
#v158 = v158.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v158.trim(3, 0)
#v158 = v158.assumeFPS(16)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-4 (camera start, anchor 4)
v158 = v158.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v158.trim(5, 0)
#return v158.histogram.prefetch
#return v158.colorYUV(gain_y = 80).hist_levels.prefetch
}
if (s8_want("v159")) {
v159 = full.trim(8435, 8442)
v159 = v159.crop(left + 60, top + 10, right + 60, bot + 10)
#v159 = v159.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v159 = v159.trim(0, -1).colorYUV(gain_Y = -40) +\
#       v159.trim(1, 0)
#v159 = v159.trim(0, 1).deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false) +\
#       v159.trim(2, 0)
v159 = v159.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v159.trim(3, 0)
#v159 = v159.assumeFPS(16)
#return v159.histogram.prefetch
#return v159.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v160")) {
v160 = full.trim(8443, 8451)
v160 = v160.crop(left + 60, top + 10, right + 60, bot + 10)
#v160 = v160.autolevels(input_low = 14, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
#v160 = v160.trim(0, -1).colorYUV(off_Y = -10, gain_Y = +10) +\
#       v160.trim(1, 0).colorYUV(gain_Y = +20)
# JOB 28 B (2026-12-28, tests\2026-12-28-colour-batch): Bck 0-2 (camera start, anchor 2)
v160 = v160.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v160.trim(3, 0)
#v160 = v160.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
#       v160.trim(3, 0)
#v160 = v160.assumeFPS(16)
#return v160.histogram.prefetch
#return v160.colorYUV(gain_y = 80).hist_levels.prefetch
}
# 8443, 8452, 8478, 8502, 8516, 8531, 8564, 8582, 8614, 8619, 8625, 8640, 8653, 8720, 8746, 8792, 8798, 8834, 8887, 8936, #180
#global filter16 = true

import("..\common.avs")

/*

#******

# 129

v129 = LSMASHVideoSource(dst_dir + "v129f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v129o = v129
v129 = v129.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.3 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v129i = v129
v129 = v129.s8_exprF(ex_y)
#v129 = v129.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v129a = v129i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v129i.interleave(v129).hist_levels.prefetch
v129 = v129.adjustSize
v129 = v129.s8_toYV24      # 8 bit, ordered dither
v129 = v129.assumeFPS(18)
v129 = v129.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v129.prefetch
#adjustframerate

v130 = LSMASHVideoSource(dst_dir + "v130f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v130o = v130
v130 = v130.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.3 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v130i = v130
v130 = v130.s8_exprF(ex_y)
#v130 = v130.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v130a = v130i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v130i.interleave(v130).hist_levels.prefetch
v130 = v130.adjustSize
v130 = v130.s8_toYV24      # 8 bit, ordered dither
v130 = v130.assumeFPS(18)
v130 = v130.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v130.prefetch
#adjustframerate

v131 = LSMASHVideoSource(dst_dir + "v131f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v131o = v131
v131 = v131.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.3 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v131i = v131
v131 = v131.s8_exprF(ex_y)
#v131 = v131.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v131a = v131i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v131i.interleave(v131).hist_levels.prefetch
v131 = v131.adjustSize
v131 = v131.s8_toYV24      # 8 bit, ordered dither
v131 = v131.assumeFPS(18)
v131 = v131.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v131.prefetch
#adjustframerate

v132 = LSMASHVideoSource(dst_dir + "v132f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v132o = v132
#return v132.histogram.prefetch
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 1, clamp: frames before 1 take the GamMac analysis and the stretch points of frame 1, averaging window kept inside head .. tail
v132 = v132.AdjustColorF(head = 1, ou = +2, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
#return v132.crop(500, 200, -400, -200).histogram.prefetch
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.7 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v132i = v132
v132 = v132.s8_exprCF(ex_y, ex_u, ex_v)
v132 = v132.s8_autoLevelsCF(head = 1, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.003, border_l=10, border_r=10)
v132 = v132.s8_levelsCF(input_low = 0, output_low = 4, input_high = 255, output_high = 240)
#v132a = v132i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v132 = v132.s8_offsetUVF(off_u = -2, off_v = -2)
#return v132.histogram.prefetch
#return v132i.interleave(v132).hist_levels.prefetch
v132 = v132.adjustSize
v132 = v132.assumeFPS(18)
v132 = v132.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v132 = v132.s8_toYUV8      # 8 bit, ordered dither
v132 = v132.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v132.prefetch
#adjustframerate

v133 = LSMASHVideoSource(dst_dir + "v133f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v133o = v133
#return v133.histogram.prefetch
v133 = v133.AdjustColorF(head = 2, ou = +8, ov = -4, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v133i = v133
v133 = v133.s8_exprCF(ex_y, ex_u, ex_v)
v133 = v133.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.009, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v133a = v133i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v133 = v133.s8_offsetUVF(off_u = -2, off_v = -2)
#return v133.hist_levels.prefetch
#return v133i.interleave(v133).hist_levels.prefetch
v133 = v133.adjustSize
v133 = v133.assumeFPS(18)
v133 = v133.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v133 = v133.s8_toYUV8      # 8 bit, ordered dither
v133 = v133.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v133.prefetch
#adjustframerate

v134 = LSMASHVideoSource(dst_dir + "v134f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
#v134 = v134.autolevels(input_low = 0, output_low = 0, input_high = 255, output_high = 235, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
v134o = v134
#return v134.histogram.prefetch
v134 = v134.AdjustColorF(head = 2, ou = +12, ov = -4, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v134i = v134
v134 = v134.s8_exprCF(ex_y, ex_u, ex_v)
v134 = v134.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.009, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v134a = v134i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v134 = v134.s8_offsetUVF(off_u = -2, off_v = -2)
#return v134i.interleave(v134).hist_levels.prefetch
v134 = v134.adjustSize
v134 = v134.assumeFPS(18)
v134 = v134.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v134 = v134.s8_toYUV8      # 8 bit, ordered dither
v134 = v134.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v134.prefetch
#adjustframerate

v135 = LSMASHVideoSource(dst_dir + "v135f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v135o = v135
v135 = v135.AdjustColorF(ou = +4, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v135i = v135
v135 = v135.s8_exprCF(ex_y, ex_u, ex_v)
v135 = v135.s8_autoLevelsCF(filterRadius=9, ignore_low=0.009, ignore_high=0.0003)
#v135a = v135i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v135 = v135.s8_offsetUVF(off_u = -2, off_v = -2)
#return v135i.interleave(v135).hist_levels.prefetch
v135 = v135.adjustSize
v135 = v135.assumeFPS(18)
v135 = v135.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v135 = v135.s8_toYUV8      # 8 bit, ordered dither
v135 = v135.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v135.prefetch
#adjustframerate

v136 = LSMASHVideoSource(dst_dir + "v136f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v136o = v136
v136 = v136.AdjustColorF(ou = +4, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v136i = v136
v136 = v136.s8_exprCF(ex_y, ex_u, ex_v)
v136 = v136.s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)
#v136a = v136i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v136 = v136.s8_offsetUVF(off_u = -2, off_v = -2)
#return v136i.interleave(v136).hist_levels.prefetch
v136 = v136.adjustSize
v136 = v136.assumeFPS(18)
v136 = v136.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v136 = v136.s8_toYUV8      # 8 bit, ordered dither
v136 = v136.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v136.prefetch
#adjustframerate

v137 = LSMASHVideoSource(dst_dir + "v137f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
#return v137.histogram.prefetch
v137o = v137
v137 = v137.AdjustColorF(head = 2, ou = +4, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v137i = v137
v137 = v137.s8_exprCF(ex_y, ex_u, ex_v)
v137 = v137.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v137a = v137i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v137 = v137.s8_offsetUVF(off_u = -2, off_v = -2)
#return v137i.interleave(v137).hist_levels.prefetch
v137 = v137.adjustSize
v137 = v137.assumeFPS(18)
v137 = v137.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v137 = v137.s8_toYUV8      # 8 bit, ordered dither
v137 = v137.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v137.prefetch
#adjustframerate

v138 = LSMASHVideoSource(dst_dir + "v138f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v138o = v138
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): one s8_autoLevelsCF over the clip instead of the 2025 scene split, head 3: frames before 3 take the GamMac analysis and the stretch points of frame 3
v138 = v138.AdjustColorF(head = 3, ou = +4, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v138i = v138
v138 = v138.s8_exprCF(ex_y, ex_u, ex_v)
# 2025: AutoLevels' scene detection split this clip 0-2 | 3-60; the split is gone since JOB 28 B (the master now levels the start in d)
v138 = v138.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.003)
#v138a = v138i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v138 = v138.s8_offsetUVF(off_u = -2, off_v = -2)
#return v138i.interleave(v138).hist_levels.prefetch
v138 = v138.adjustSize
v138 = v138.assumeFPS(18)
v138 = v138.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v138 = v138.s8_toYUV8      # 8 bit, ordered dither
v138 = v138.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v138.prefetch
#adjustframerate

v139 = LSMASHVideoSource(dst_dir + "v139f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v139o = v139
v139 = v139.AdjustColorF(ou = +10, ov = -8, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v139i = v139
v139 = v139.s8_exprCF(ex_y, ex_u, ex_v)
v139 = v139.s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)
#v139a = v139i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v139i.interleave(v139).hist_levels.prefetch
v139 = v139.adjustSize
v139 = v139.assumeFPS(18)
v139 = v139.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v139 = v139.s8_toYUV8      # 8 bit, ordered dither
v139 = v139.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v139.prefetch
#adjustframerate

v140 = LSMASHVideoSource(dst_dir + "v140f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v140o = v140
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 4, clamp: frames before 4 take the GamMac analysis and the stretch points of frame 4, averaging window kept inside head .. tail
v140 = v140.AdjustColorF(head = 4, ou = +10, ov = -10, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex,\
                        bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 140,140, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v140i = v140
v140 = v140.s8_exprCF(ex_y, ex_u, ex_v)
v140 = v140.s8_autoLevelsCF(head = 4, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v140a = v140i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v140i.interleave(v140).hist_levels.prefetch
v140 = v140.adjustSize
v140 = v140.assumeFPS(18)
v140 = v140.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v140 = v140.s8_toYUV8      # 8 bit, ordered dither
v140 = v140.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v140.prefetch
#adjustframerate

v141 = LSMASHVideoSource(dst_dir + "v141f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v141o = v141
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 4, clamp: frames before 4 take the GamMac analysis and the stretch points of frame 4, averaging window kept inside head .. tail
v141 = v141.AdjustColorF(head = 4, ou = +10, ov = -10, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex,\
                        bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 141,141, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v141i = v141
v141 = v141.s8_exprCF(ex_y, ex_u, ex_v)
v141 = v141.s8_autoLevelsCF(head = 4, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v141a = v141i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v141i.interleave(v141).hist_levels.prefetch
v141 = v141.adjustSize
v141 = v141.assumeFPS(18)
v141 = v141.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v141 = v141.s8_toYUV8      # 8 bit, ordered dither
v141 = v141.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v141.prefetch
#adjustframerate

v142 = LSMASHVideoSource(dst_dir + "v142f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v142o = v142
v142 = v142.AdjustColorF(head = 2, ou = +10, ov = -10, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex,\
                        bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 141,141, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v142i = v142
v142 = v142.s8_exprCF(ex_y, ex_u, ex_v)
v142 = v142.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-25): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v142a = v142i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v142i.interleave(v142).hist_levels.prefetch
v142 = v142.adjustSize
v142 = v142.assumeFPS(18)
v142 = v142.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v142 = v142.s8_toYUV8      # 8 bit, ordered dither
v142 = v142.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v142.prefetch
#adjustframerate

v143 = LSMASHVideoSource(dst_dir + "v143f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v143o = v143
v143 = v143.AdjustColorF(head = 3, ou = +10, ov = -10, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex,\
                        bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 142,142, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v143i = v143
v143 = v143.s8_exprCF(ex_y, ex_u, ex_v)
v143 = v143.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-25): GamMac (head in AdjustColorF) and the levels of frames before 3 come from frame 3
#v143a = v143i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v143i.interleave(v143).hist_levels.prefetch
v143 = v143.adjustSize
v143 = v143.assumeFPS(18)
v143 = v143.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v143 = v143.s8_toYUV8      # 8 bit, ordered dither
v143 = v143.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v143.prefetch
#adjustframerate

v144 = LSMASHVideoSource(dst_dir + "v144f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v144o = v144
v144 = v144.AdjustColorF(ou = +2, ov = -2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v144i = v144
v144 = v144.s8_exprCF(ex_y, ex_u, ex_v)
v144 = v144.s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v144a = v144i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v144 = v144.s8_offsetUVF(off_u = -2, off_v = -2)
#return v144i.interleave(v144).hist_levels.prefetch
v144 = v144.adjustSize
v144 = v144.assumeFPS(18)
v144 = v144.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v144 = v144.s8_toYUV8      # 8 bit, ordered dither
v144 = v144.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v144.prefetch
#adjustframerate

v145 = LSMASHVideoSource(dst_dir + "v145f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v145o = v145
v145 = v145.AdjustColorF(head = 2, ou = +2, ov = -2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v145i = v145
v145 = v145.s8_exprCF(ex_y, ex_u, ex_v)
v145 = v145.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v145a = v145i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v145 = v145.s8_offsetUVF(off_u = -2, off_v = -0)
#return v145i.interleave(v145).hist_levels.prefetch
v145 = v145.adjustSize
v145 = v145.assumeFPS(18)
v145 = v145.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v145 = v145.s8_toYUV8      # 8 bit, ordered dither
v145 = v145.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v145.prefetch
#adjustframerate

v146 = LSMASHVideoSource(dst_dir + "v146f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v146o = v146
v146 = v146.AdjustColorF(ou = +2, ov = -2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex,\
                        bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 145,145, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v146i = v146
v146 = v146.s8_exprCF(ex_y, ex_u, ex_v)
v146 = v146.s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v146a = v146i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v146 = v146.s8_offsetUVF(off_u = -2, off_v = -2)
#return v146i.interleave(v146).hist_levels.prefetch
v146 = v146.adjustSize
v146 = v146.assumeFPS(18)
v146 = v146.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v146 = v146.s8_toYUV8      # 8 bit, ordered dither
v146 = v146.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v146.prefetch
#adjustframerate

v147 = LSMASHVideoSource(dst_dir + "v147f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v147o = v147
v147 = v147.AdjustColorF(head = 3, ou = +2, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v147i = v147
v147 = v147.s8_exprCF(ex_y, ex_u, ex_v)
v147 = v147.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 3 come from frame 3
#v147a = v147i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v147i.interleave(v147).hist_levels.prefetch
v147 = v147.adjustSize
v147 = v147.assumeFPS(18)
v147 = v147.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v147 = v147.s8_toYUV8      # 8 bit, ordered dither
v147 = v147.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v147.prefetch
#adjustframerate

v148 = LSMASHVideoSource(dst_dir + "v148f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v148o = v148
v148 = v148.AdjustColorF(head = 3, ou = +2, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v148i = v148
v148 = v148.s8_exprCF(ex_y, ex_u, ex_v)
v148 = v148.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 3 come from frame 3
#v148a = v148i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v148 = v148.s8_offsetUVF(off_u = -2, off_v = -2)
#return v148i.interleave(v148).hist_levels.prefetch
v148 = v148.adjustSize
v148 = v148.assumeFPS(18)
v148 = v148.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v148 = v148.s8_toYUV8      # 8 bit, ordered dither
v148 = v148.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v148.prefetch
#adjustframerate

v149 = LSMASHVideoSource(dst_dir + "v149f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v149o = v149
v149 = v149.AdjustColorF(ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v149i = v149
v149 = v149.s8_exprCF(ex_y, ex_u, ex_v)
v149 = v149.s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v149a = v149i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v149 = v149.s8_offsetUVF(off_u = +2, off_v = -0)
#return v149i.interleave(v149).hist_levels.prefetch
v149 = v149.adjustSize
v149 = v149.assumeFPS(18)
v149 = v149.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v149 = v149.s8_toYUV8      # 8 bit, ordered dither
v149 = v149.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v149.prefetch
#adjustframerate

v150 = LSMASHVideoSource(dst_dir + "v150f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v150o = v150
v150 = v150.AdjustColorF(head = 2, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v150i = v150
v150 = v150.s8_exprCF(ex_y, ex_u, ex_v)
v150 = v150.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v150a = v150i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v150 = v150.s8_offsetUVF(off_u = +2, off_v = -0)
#return v150i.interleave(v150).hist_levels.prefetch
v150 = v150.adjustSize
v150 = v150.assumeFPS(18)
v150 = v150.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v150 = v150.s8_toYUV8      # 8 bit, ordered dither
v150 = v150.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v150.prefetch
#adjustframerate

v151 = LSMASHVideoSource(dst_dir + "v151f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v151o = v151
v151 = v151.AdjustColorF(head = 2, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v151i = v151
v151 = v151.s8_exprCF(ex_y, ex_u, ex_v)
v151 = v151.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v151a = v151i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v151 = v151.s8_offsetUVF(off_u = +2, off_v = -0)
#return v151i.interleave(v151).hist_levels.prefetch
v151 = v151.adjustSize
v151 = v151.assumeFPS(18)
v151 = v151.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v151 = v151.s8_toYUV8      # 8 bit, ordered dither
v151 = v151.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v151.prefetch
#adjustframerate

v152 = LSMASHVideoSource(dst_dir + "v152f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v152o = v152
v152 = v152.AdjustColorF(head = 2, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v152i = v152
v152 = v152.s8_exprCF(ex_y, ex_u, ex_v)
v152 = v152.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v152a = v152i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v152i.interleave(v152).hist_levels.prefetch
v152 = v152.adjustSize
v152 = v152.assumeFPS(18)
v152 = v152.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v152 = v152.s8_toYUV8      # 8 bit, ordered dither
v152 = v152.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v152.prefetch
#adjustframerate

v153 = LSMASHVideoSource(dst_dir + "v153f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v153o = v153
# start-frame fix (2026-12-26): GamMac (head in AdjustColorF) analyses frame 2 for the frames before it; the scene-split s8_autoLevelsCF calls below are unchanged
v153 = v153.AdjustColorF(head = 2, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v153i = v153
v153 = v153.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0-2 | 3 | 4-9
v153 = v153.trim(0, -3).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v153.trim(3, -1).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v153.trim(4, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v153a = v153i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v153i.interleave(v153).hist_levels.prefetch
v153 = v153.adjustSize
v153 = v153.assumeFPS(18)
v153 = v153.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v153 = v153.s8_toYUV8      # 8 bit, ordered dither
v153 = v153.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v153.prefetch
#adjustframerate

v154 = LSMASHVideoSource(dst_dir + "v154f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v154o = v154
v154 = v154.AdjustColorF(ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v154i = v154
v154 = v154.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0-1 | 2-30 | 31
v154 = v154.trim(0, -2).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v154.trim(2, -29).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v154.trim(31, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v154a = v154i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v154i.interleave(v154).hist_levels.prefetch
v154 = v154.adjustSize
v154 = v154.assumeFPS(18)
v154 = v154.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v154 = v154.s8_toYUV8      # 8 bit, ordered dither
v154 = v154.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v154.prefetch
#adjustframerate

v155 = LSMASHVideoSource(dst_dir + "v155f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v155o = v155
v155 = v155.AdjustColorF(ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v155i = v155
v155 = v155.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0 | 1-7 | 8-15 | 16-36
v155 = v155.trim(0, -1).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v155.trim(1, -7).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v155.trim(8, -8).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v155.trim(16, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v155a = v155i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v155i.interleave(v155).hist_levels.prefetch
v155 = v155.adjustSize
v155 = v155.assumeFPS(18)
v155 = v155.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v155 = v155.s8_toYUV8      # 8 bit, ordered dither
v155 = v155.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v155.prefetch
#adjustframerate

v156 = LSMASHVideoSource(dst_dir + "v156f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v156o = v156
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 3, clamp: frames before 3 take the GamMac analysis and the stretch points of frame 3, averaging window kept inside head .. tail
v156 = v156.AdjustColorF(head = 3, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v156i = v156
v156 = v156.s8_exprCF(ex_y, ex_u, ex_v)
v156 = v156.s8_autoLevelsCF(head = 3, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v156a = v156i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v156i.interleave(v156).hist_levels.prefetch
v156 = v156.adjustSize
v156 = v156.assumeFPS(18)
v156 = v156.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v156 = v156.s8_toYUV8      # 8 bit, ordered dither
v156 = v156.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v156.prefetch
#adjustframerate

v157 = LSMASHVideoSource(dst_dir + "v157f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v157o = v157
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 3: frames before 3 take the GamMac analysis and the stretch points of frame 3
v157 = v157.AdjustColorF(head = 3, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v157i = v157
v157 = v157.s8_exprCF(ex_y, ex_u, ex_v)
v157 = v157.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v157a = v157i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v157i.interleave(v157).hist_levels.prefetch
v157 = v157.adjustSize
v157 = v157.assumeFPS(18)
v157 = v157.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v157 = v157.s8_toYUV8      # 8 bit, ordered dither
v157 = v157.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v157.prefetch
#adjustframerate

v158 = LSMASHVideoSource(dst_dir + "v158f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v158o = v158
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): one s8_autoLevelsCF over the clip instead of the 2025 scene split, head 4: frames before 4 take the GamMac analysis and the stretch points of frame 4
v158 = v158.AdjustColorF(head = 4, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.9 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v158i = v158
v158 = v158.s8_exprCF(ex_y, ex_u, ex_v)
# 2025: AutoLevels' scene detection split this clip 0 | 1-39; the split is gone since JOB 28 B (the master now levels the start in d)
v158 = v158.s8_autoLevelsCF(head = 4, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
v158 = v158.s8_blackMatchCF(13, 19.8)    # cb (user 2026-12-29, tests\2026-12-29-start-black): frames 0-13 take the 2 % luma point 19.8 = the mean of frames 14-23 (measured on this chain, JOB 31)
#v158a = v158i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v158i.interleave(v158).hist_levels.prefetch
v158 = v158.adjustSize
v158 = v158.assumeFPS(18)
v158 = v158.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v158 = v158.s8_toYUV8      # 8 bit, ordered dither
v158 = v158.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v158.prefetch
#adjustframerate

v159 = LSMASHVideoSource(dst_dir + "v159f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v159o = v159
v159 = v159.AdjustColorF(head = 2, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.9 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v159i = v159
v159 = v159.s8_exprCF(ex_y, ex_u, ex_v)
v159 = v159.s8_autoLevelsCF(head = 2, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)    # start-frame fix (2026-12-26): GamMac (head in AdjustColorF) and the levels of frames before 2 come from frame 2
#v159a = v159i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v159i.interleave(v159).hist_levels.prefetch
v159 = v159.adjustSize
v159 = v159.assumeFPS(18)
v159 = v159.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v159 = v159.s8_toYUV8      # 8 bit, ordered dither
v159 = v159.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v159.prefetch
#adjustframerate

v160 = LSMASHVideoSource(dst_dir + "v160f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v160o = v160
v160 = v160.AdjustColorF(ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 2.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v160i = v160
v160 = v160.s8_exprCF(ex_y, ex_u, ex_v)
# scenes as AutoLevels' scene detection made them in 2025 (debug = true; the 8-bit split gives the identical output): 0 | 1-8
v160 = v160.trim(0, -1).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003) +\
       v160.trim(1, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v160a = v160i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v160i.interleave(v160).hist_levels.prefetch
v160 = v160.adjustSize
v160 = v160.assumeFPS(18)
v160 = v160.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v160 = v160.s8_toYUV8      # 8 bit, ordered dither
v160 = v160.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v160.prefetch
#adjustframerate

#******
*/