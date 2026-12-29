SetFilterMTMode("DEFAULT_MT_MODE", 2)
SetFilterMTMode("SVSuper",1)
SetFilterMTMode("SVAnalyse",1)
SetFilterMTMode("SVSmoothFps",1)
SetFilterMTMode("MaskUpdate", MT_SERIALIZED)

import("..\s8_functions.avs")
import("..\deflick_overlapped.avs")

#global s8_preview = "v385"    # preview with this master opened by itself: build only this clip ("all" = every clip; s8_want)

v0 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\11214 Bakhtin 02 S8.720p.mov")
v0 = v0.assumefps(18)
#return v0
#return v0.trim(10535, 10555)

scan1 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\1 cast.Res2K43.Aspect43In43.Speed18Fps.mov")
scan1 = scan1.assumefps(18)
scan2 = LSMASHVideoSource("E:\media\video\Super8\Sources\1977-1979\2 cast.Res2K43.Aspect43In43.Speed18Fps.mov")
scan2 = scan2.assumefps(18)
scan1 = scan1.trim(0, scan1.frameCount - 2) + scan2.trim(108, 0)

last = scan1
assumefps(18)

full = last
full_nodb = full     # the scan without deblockJpeg: clips that keep the 2025 look take it (user 2026-12-28, ENHANCEMENTS.md)
full = full.deblockJpeg()

crop(56, 94, -100, -98)

w = width
h = height
w = w*900/h
h = 900
gaussResize(w, h)
#return last.autolevels(filterRadius=0, border_l = 100, ignore_high=0.003).histogram("levels").Prefetch

# 69,   139,   174,  213,  237,  300,  320,  366,  387,  425,  455,  476,  616,  669,  969,  984, 1227, 1335, 1377, 1464, # 20 
#skip (2478, 2482)
# 1678, 1790, 1936, 2011, 2090, 2133, 2157, 2223, 2276, 2295, 2312, 2368, 2430, 2478, 2483, 2540, 2607, 2635, 2703, 2748, # 40
#skip (3387, 3398)
# 2777, 2846, 2861, 2938, 2952, 2964, 3025, 3109, 3163, 3200, 3240, 3272, 3296, 3313, 3322, 3349, 3387, 3399, 3543, 3561, # 60
# 3570, 3853, 3870, 3878, 3889, 4215, 4227, 4240, 4245, 4364, 4379, 4401, 4525, 4604, 4611, 4714, 4774, 4807, 4838, 4873, # 80
# 4889, 4901, 4909, 4916, 4920, 4924, 4931, 4951, 4961, 4968, 4971, 4989, 5023, 5032, 5075, 5092, 5116, 5136, 5148, 5153, # 100
# 5160, 5248, 5368, 5399, 5411, 5445, 5468, 5477, 5500, 5539, 5573, 5589, 5691, 5722, 5770, 5785, 5825, 5851, 5860, 5911, # 120
# 5937, 5961, 5987, 6049, 6200, 6305, 6369, 6396, 6429, 6484, 6544, 6577, 6613, 6680, 6798, 6892, 7033, 7120, 7330, 7391, # 140
# 7522, 7566, 7589, 7614, 7673, 7722, 7771, 7793, 7829, 7976, 8033, 8047, 8155, 8270, 8280, 8312, 8349, 8377, 8395, 8435, # 160
# 8443, 8452, 8478, 8502, 8516, 8531, 8564, 8582, 8614, 8619, 8625, 8640, 8653, 8720, 8746, 8792, 8798, 8834, 8887, 8936, # 180
# 8944, 8973, 8977, 9014, 9055, 9076, 9155, 9187, 9244, 9252, 9307, 9316, 9362, 9420, 9427, 9447, 9467, 9472, 9561, 9599, # 200
# 9700, 9715, 9830, 9846, 9902, 9995, 10089, 10112, 10160, 10166, 10199, 10239, 10271, 10304, 10334, 10340, 10372, 10388, # 218
# 10401, 10439, 10445, 10450, 10456, 10463, 10484, 10493, 10514, 10535, 10539, 10641, 10680, 10720, 10762, 10859, 10884,  # 235
#skip (11318, 11326)
# 10893, 10935, 10951, 10975, 11009, 11014, 11179, 11209, 11318, 11327, 11358, 11460, 11500, 11581, 11720, 11812, 11874,  # 252 
# 11971, 12071, 12162, 12291, 12405, 12431, 12499, 12529, 12545, 12675, 12700, 12753, 12946, 13067, 13184, 13396, 13455,  # 269
# 13504, 13562, 13586, 13616, 13655, 13683, 13765, 13977, 14035, 14114, 14194, 14286, 14351, 14445, 14521, 14589, 14655,  # 286
#skip (15922, 15933) (15934, 15954)
# 14745, 14830, 14936, 15036, 15304, 15469, 15520, 15577, 15623, 15712, 15725, 15818, 15864, 15908, 15922, 15934, 15955,  # 303
#skip (16630, 16645)
# 16053, 16226, 16268, 16475, 16500, 16555, 16630, 16646, 16721, 16886, 16957, 17057, 17149, 17187, 17232, 17289, 17385,  # 320
# 17434, 17436, 17478, 17496, 17547, 17719, 17803, 17860, 17920, 17928, 17931, 18017, 18031, 18061, 18134, 18203, 18341,  # 337
#skip/merge (18615, 18658)
# 18396, 18447, 18474, 18529, 18564, 18575, 18602, 18615, 18659, 18714, 18863, 19066, 19125, 19243, 19334, 19351, 19479,  # 354
# 19596, 19629, 19730, 19822, 19954, 20033, 20070, 20164, 20196, 20340, 20472, 20650, 20817, 20996, 21088, 21192, 21347,  # 371
# 21370, 21429, 21457, 21534, 21584, 21620, 21678, 21786, 21903, 21997, 22042, 22097, 22140, 22217, 22311, 22350, 22469,  # 388
# 22562, 22700, 22789, 22860, 22985, 23052, 23121, 23258, 23398, 23559, 23569, 23698, 23702, 23769, 23890, 23971, 24067,  # 405
# 24247, 24297, 24381, 24446, 24513, 24564, 24661, 24744, 24825, 24870                                                    # 415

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

if (s8_want("v385")) {
v385 = full.trim(22790, 22859)
v385 = v385.crop(left + 60, top + 0, right + 60, bot + 0)
#v385 = v385.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v385 = v385.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v385.trim(4, 28) +\
       v385.trim(29, 32).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false) +\
       v385.trim(33, 61) +\
       v385.trim(62, 65).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false) +\
       v385.trim(66, 0)
#return v385.histogram.assumeFPS(18).prefetch
#return v385.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v386")) {
v386 = full.trim(22861, 22984)
v386 = v386.crop(left + 60, top + 0, right + 60, bot + 0)
#v386 = v386.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v386 = v386.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v386.trim(3, 22) +\
       v386.trim(23, 26).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v386.trim(27, 55) +\
       v386.trim(56, 59).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v386.trim(60, 88) +\
       v386.trim(89, 92).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v386.trim(93, 121) +\
       v386.trim(122, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v386.histogram.assumeFPS(18).prefetch
#return v386.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v387")) {
v387 = full.trim(22985, 23051)
#v387 = v387.crop(left + 60, top + 0, right + 60, bot + 0)
v387 = v387.trim(0, 54).crop(left + 60, top + 0, right + 60, bot + 0) +\
       v387.trim(55, -1).crop(left + 60, top + 60, right + 60, bot + 60) +\
       v387.trim(56, 0).crop(left + 60, top + 0, right + 60, bot + 0)
#v387 = v387.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v387 = v387.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v387.trim(3, 31) +\
       v387.trim(32, 35).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v387.trim(36, 0)
#return v387.histogram.assumeFPS(18).prefetch
#return v387.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v388")) {
v388 = full.trim(23052, 23120)
v388 = v388.crop(left + 60, top + 0, right + 60, bot + 0)
#v388 = v388.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v388 = v388.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v388.trim(3, 31) +\
       v388.trim(32, 36).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v388.trim(37, 65) +\
       v388.trim(66, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v388.histogram.assumeFPS(18).prefetch
#return v388.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v389")) {
v389 = full.trim(23121, 23257)
v389 = v389.crop(left + 60, top + 0, right + 60, bot + 0)
#v389 = v389.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v389 = v389.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v389.trim(4, 30) +\
       v389.trim(31, 34).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v389.trim(35, 100) +\
       v389.trim(101, 104).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v389.trim(105, 0)
#return v389.histogram.assumeFPS(18).prefetch
#return v389.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v390")) {
v390 = full.trim(23258, 23397)
#v390 = v390.crop(left + 60, top + 0, right + 60, bot + 0)
v390 = v390.trim(0, 72).crop(left + 60, top - 30, right + 60, bot - 30) +\
       v390.trim(73, -1).crop(left + 60, top + 100, right + 60, bot + 100) +\
       v390.trim(74, 0).crop(left + 60, top - 30, right + 60, bot - 30)
#v390 = v390.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v390 = v390.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v390.trim(4, 33) +\
       v390.trim(34, 37).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v390.trim(38, 69) +\
       v390.trim(70, 73).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v390.trim(74, 104) +\
       v390.trim(105, 109).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v390.trim(110, 0)
#return v390.histogram.assumeFPS(18).prefetch
#return v390.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v391")) {
v391 = full.trim(23398, 23558)
v391 = v391.crop(left + 60, top + 0, right + 60, bot + 0)
#v391 = v391.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v391 = v391.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v391.trim(5, 36) +\
       v391.trim(37, 41).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v391.trim(42, 73) +\
       v391.trim(74, 77).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v391.trim(78, 109) +\
       v391.trim(110, 115).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v391.trim(116, 146) +\
       v391.trim(147, 152).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v391.trim(153, 0)
#return v391.histogram.assumeFPS(18).prefetch
#return v391.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v392")) {
v392 = full.trim(23559, 23568)
v392 = v392.crop(left + 60, top + 0, right + 60, bot + 0)
#v392 = v392.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v392 = v392.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v392.trim(3, 7).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v392.trim(8, 0)
#return v392.histogram.assumeFPS(18).prefetch
#return v392.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v393")) {
v393 = full.trim(23569, 23697)
v393 = v393.crop(left + 60, top + 0, right + 60, bot + 0)
#v393 = v393.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v393 = v393.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v393.trim(3, 7).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v393.trim(8, 12) +\
       v393.trim(13, 17).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v393.trim(18, 50) +\
       v393.trim(51, 56).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v393.trim(57, 87) +\
       v393.trim(88, 91).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v393.trim(92, 125) +\
       v393.trim(126, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v393.histogram.assumeFPS(18).prefetch
#return v393.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v394")) {
v394 = full.trim(23698, 23701)
v394 = v394.crop(left + 60, top + 0, right + 60, bot + 0)
#v394 = v394.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v394 = v394.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v394.trim(2, 0)
#return v394.histogram.assumeFPS(18).prefetch
#return v394.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v395")) {
v395 = full.trim(23702, 23768)
v395 = v395.crop(left + 60, top + 0, right + 60, bot + 0)
#v395 = v395.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v395o = v0.trim(23654, 23738)
v395o = v395o.crop(160, 4, -160, -4)
v395o = v395o.autolevels(input_low = 30, output_low = 0, input_high = 255, output_high = 220, autolevel = false)
v395o = v395o.spline64resize(v395.width, v395.height, -20, -0, v395o.width + 70, v395o.height + 20)
v395 = v395.trim(0, 8) + v395o.trim(0, -1) + v395.trim(9, -1) +\
                         v395o.trim(2, -1) + v395.trim(10, 11) +\
                         v395o.trim(5, -1) + v395.trim(12, -1) +\
                         v395o.trim(7, -1) + v395.trim(13, -1) +\
                         v395o.trim(9, -1) + v395.trim(14, -1) +\
                         v395o.trim(11, -1) + v395.trim(15, -1) +\
                         v395o.trim(13, -1) + v395.trim(16, -1) +\
                         v395o.trim(15, -1) + v395.trim(17, -1) +\
                         v395o.trim(17, -1) + v395.trim(18, -1) +\
                         v395o.trim(19, -1) + v395.trim(19, -1) +\
                         v395o.trim(21, -1) + v395.trim(20, -1) +\
                         v395o.trim(23, -1) + v395.trim(21, -1) +\
                         v395o.trim(25, -1) + v395.trim(22, -1) +\
                         v395o.trim(27, -1) + v395.trim(23, -1) +\
                         v395o.trim(29, -1) + v395.trim(24, -1) +\
                         v395o.trim(31, -1) + v395.trim(25, -1) +\
                         v395o.trim(33, -1) + v395.trim(26, -1) +\
                         v395o.trim(35, -1) + v395.trim(27, -1) +\
                         v395o.trim(37, -1) + v395.trim(28, -1) +\
                         v395o.trim(39, -1) + v395.trim(29, -1) +\
                         v395o.trim(41, -1) + v395.trim(30, -1) +\
                         v395o.trim(43, -1) + v395.trim(31, -1) +\
                         v395o.trim(45, -1) + v395.trim(32, -1) +\
                         v395o.trim(47, -1) + v395.trim(33, -1) +\
                         v395o.trim(49, -1) + v395.trim(34, -1) +\
                         v395o.trim(51, -1) + v395.trim(35, -1) +\
                         v395o.trim(53, -1) + v395.trim(36, -1) +\
                         v395o.trim(55, -1) + v395.trim(37, -1) +\
                         v395o.trim(57, -1) + v395.trim(38, -1) +\
                         v395o.trim(59, -1) + v395.trim(39, -1) +\
                         v395o.trim(61, -1) + v395.trim(40, -1) +\
                         v395o.trim(63, -1) + v395.trim(41, -1) +\
                         v395o.trim(65, -1) + v395.trim(42, -1) +\
                         v395o.trim(67, -1) + v395.trim(43, -1) +\
                         v395o.trim(69, -1) + v395.trim(44, -1) +\
                         v395o.trim(71, -1) + v395.trim(45, -1) +\
                         v395o.trim(73, -1) + v395.trim(46, -1) +\
                         v395o.trim(75, -1) + v395.trim(47, -1) +\
                         v395o.trim(77, -1) + v395.trim(48, -1) +\
                         v395o.trim(79, -1) + v395.trim(49, -1) +\
                         v395o.trim(81, -1) + v395.trim(50, 51) +\
                         v395o.trim(84, -1) + v395.trim(52, 0)
v395 = v395.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v395.trim(3, 30) +\
       v395.trim(31, 35).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v395.trim(36, 70) +\
       v395.trim(70, 73).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false).trim(1, 2) +\
       v395.trim(73, 106) +\
       v395.trim(107, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#v395 = v395.deflickOverlapped(width = 10000, step = 100, radius = 1, toward_darkest = true, right2left = false)
v395 = v395.extractY.convertToYV24
#return v395.histogram.assumeFPS(18).prefetch
#return v395.colorYUV(gain_y = 80).hist_levels.prefetch
}
if (s8_want("v396")) {
v396 = full.trim(23770, 23889)
v396 = v396.crop(left + 60, top + 0, right + 60, bot + 0)
#v396 = v396.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v396 = v396.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v396.trim(4, 36) +\
       v396.trim(37, 40).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v396.trim(41, 74) +\
       v396.trim(75, 80).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v396.trim(81, 114) +\
       v396.trim(115, 0).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false)
#return v396.histogram.assumeFPS(18).prefetch
#return v396.colorYUV(gain_y = 80).hist_levels.prefetch
}
if (s8_want("v397")) {
v397 = full.trim(23890, 23970)
#v397 = v397.crop(left + 60, top + 0, right + 60, bot + 0)
v397 = v397.trim(0, 15).crop(left + 60, top + 0, right + 60, bot + 0) +\
       v397.trim(16, -1).crop(left + 60, top + 80, right + 60, bot + 80) +\
       v397.trim(17, 0).crop(left + 60, top + 0, right + 60, bot + 0)
#v397 = v397.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v397 = v397.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v397.trim(4, 33) +\
       v397.trim(34, 38).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v397.trim(39, 73) +\
       v397.trim(74, 78).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v397.trim(79, 0).deflickOverlappedFwd(step = 100, toward_darkest = true, right2left = false)
#return v397.histogram.assumeFPS(18).prefetch
#return v397.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v398")) {
v398 = full.trim(23971, 24066).trim(31, 0)
v398 = v398.crop(left + 60, top + 0, right + 60, bot + 0)
#v398 = v398.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v398o = v0.trim(23987, 23995)
v398o = v398o.crop(160, 4, -160, -4)
v398o = v398o.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 240, autolevel = false)
v398o = v398o.spline64resize(v398.width, v398.height, -20, -20, v398o.width + 70, v398o.height + 20)
v398 = v398o + v398.trim(9, 0)
v398 = v398.extractY.convertToYV24
v398 = v398.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v398.trim(2, 5).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v398.trim(6, 8) +\
       v398.trim(9, 12).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v398.trim(13, 41) +\
       v398.trim(42, 46).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v398.trim(47, 0)
v398 = v398.propCopy(full.trim(23971, 24066))  # frame 0 is a 720p donor frame (v0)
#return v398.histogram.assumeFPS(18).prefetch
#return v398.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v399")) {
v399 = full.trim(24067, 24246).trim(0, 105)
v399 = v399.crop(left + 60, top + 0, right + 60, bot + 0)
#v399 = v399.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v399 = v399.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v399.trim(5, 16) +\
       v399.trim(17, 21).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v399.trim(22, 58) +\
       v399.trim(59, 61).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v399.trim(62, 98) +\
       v399.trim(99, 102).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v399.trim(103, 0)
#return v399.histogram.assumeFPS(18).prefetch
#return v399.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v400")) {
v400 = full.trim(24067, 24246).trim(125, 131)
v400 = v400.crop(left + 60, top + 0, right + 60, bot + 0)
#v400 = v400.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v400o = v0.trim(24177, 24183)
v400o = v400o.crop(160, 4, -160, -4)
v400o = v400o.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 240, autolevel = false)
v400o = v400o.spline64resize(v400.width, v400.height, -20, -20, v400o.width + 70, v400o.height + 20)
v400 = v400o
v400 = v400.propCopy(full.trim(24067, 24246))  # all frames are 720p donor frames (v0)
#return v400.histogram.assumeFPS(18).prefetch
#return v400.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v401")) {
v401 = full.trim(24067, 24246).trim(170, 179)
v401 = v401.crop(left + 60, top + 10, right + 60, bot + 10)
#v401 = v401.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v401 = v401.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v401.trim(5, 0)
#return v401.histogram.assumeFPS(18).prefetch
#return v401.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v402")) {
v402 = full.trim(24247, 24290)
v402 = v402.crop(left + 60, top + 10, right + 60, bot + 10)
#v402 = v402.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v402 = v402.trim(0, 4).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v402.trim(5, 41) +\
       v402.trim(42, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v402.histogram.assumeFPS(18).prefetch
#return v402.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v403")) {
v403 = full.trim(24297, 24380)
v403 = v403.crop(left + 30, top + 10, right + 30, bot + 10)
#v403 = v403.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v403 = v403.extractY.convertToYV24
v403 = v403.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v403.trim(3, 34) +\
       v403.trim(35, 40).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v403.trim(41, 76) +\
       v403.trim(77, 82).deflickOverlappedInc(step = 100, toward_darkest = true, right2left = false) +\
       v403.trim(83, 0)
#return v403.histogram.assumeFPS(18).prefetch
#return v403.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v404")) {
v404 = full.trim(24381, 24445)
v404 = v404.crop(left + 30, top + 10, right + 30, bot + 10)
#v404 = v404.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v404 = v404.extractY.convertToYV24
v404 = v404.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v404.trim(2, 35) +\
       v404.trim(36, 40).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v404.trim(41, 0)
#return v404.histogram.assumeFPS(18).prefetch
#return v404.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v405")) {
v405 = full.trim(24446, 24512)
v405 = v405.crop(left + 30, top + 10, right + 30, bot + 10)
#v405 = v405.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v405 = v405.extractY.convertToYV24
v405 = v405.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v405.trim(2, 13) +\
       v405.trim(14, 18).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v405.trim(19, 56) +\
       v405.trim(57, 61).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v405.trim(62, 64) +\
       v405.trim(65, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v405.histogram.assumeFPS(18).prefetch
#return v405.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v406")) {
v406 = full.trim(24513, 24563)
v406 = v406.crop(left + 30, top + 10, right + 30, bot + 10)
#v406 = v406.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v406 = v406.extractY.convertToYV24
v406 = v406.trim(0, 3).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v406.trim(4, 32) +\
       v406.trim(33, 38).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v406.trim(39, 0)
#return v406.histogram.assumeFPS(18).prefetch
#return v406.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v407")) {
v407 = full.trim(24564, 24660)
v407 = v407.crop(left + 30, top + 10, right + 30, bot + 10)
#v407 = v407.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v407 = v407.extractY.convertToYV24
v407 = v407.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v407.trim(2, 25) +\
       v407.trim(26, 30).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v407.trim(31, 69) +\
       v407.trim(70, 74).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v407.trim(75, 0)
#return v407.histogram.assumeFPS(18).prefetch
#return v407.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v408")) {
v408 = full.trim(24661, 24743)
v408 = v408.crop(left + 30, top + 10, right + 30, bot + 10)
#v408 = v408.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v408 = v408.extractY.convertToYV24
v408 = v408.trim(0, 2).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v408.trim(3, 16) +\
       v408.trim(17, 22).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v408.trim(23, 60) +\
       v408.trim(61, 67).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v408.trim(68, 0)
#return v408.histogram.assumeFPS(18).prefetch
#return v408.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v409")) {
v409 = full.trim(24744, 24824)
v409 = v409.crop(left + 30, top + 10, right + 30, bot + 10)
#v409 = v409.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v409 = v409.extractY.convertToYV24
v409 = v409.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v409.trim(2, 22) +\
       v409.trim(23, 28).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v409.trim(29, 67) +\
       v409.trim(68, 72).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v409.trim(73, 0)
#return v409.histogram.assumeFPS(18).prefetch
#return v409.colorYUV(gain_y = 80).hist_levels.prefetch
}

if (s8_want("v410")) {
v410 = full.trim(24825, 24869)
v410 = v410.crop(left + 30, top + 10, right + 30, bot + 10)
#v410 = v410.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v410 = v410.extractY.convertToYV24
v410 = v410.trim(0, 1).deflickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
       v410.trim(2, 3) +\
       v410.trim(4, 19).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v410.trim(20, 31) +\
       v410.trim(32, 36).deflickOverlappedInc(step = 200, toward_darkest = true, right2left = false) +\
       v410.trim(37, 39) +\
       v410.trim(40, 0).deflickOverlappedFwd(step = 200, toward_darkest = true, right2left = false)
#return v410.histogram.assumeFPS(18).prefetch
#return v410.colorYUV(gain_y = 80).hist_levels.prefetch
}

# 24247, 24297, 24381, 24446, 24513, 24564, 24661, 24744, 24825, 24870                                                    # 415
if (s8_want("v411")) {
v411 = full_nodb.trim(24870, 24884)    # without deblockJpeg (user 2026-12-29: as close to 2025 as possible; "V3" as v275 /
                                       # v372: no dust filter, thSAD 900, 2025-style sharp)
v411 = v411.crop(left + 60, top + 10, right + 60, bot + 10)
#v411 = v411.autolevels(input_low = 8, output_low = 0, input_high = 255, output_high = 235, autolevel = false)
v411 = v411.extractY.convertToYV24
#return v411.histogram.assumeFPS(18).prefetch
#return v411.colorYUV(gain_y = 80).hist_levels.prefetch
}
#global filter16 = true    # s8_functions.avs sets it

import("..\common.avs")

/*

#******

# 385

v385 = LSMASHVideoSource(dst_dir + "v385f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v385o = v385
v385 = v385.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v385i = v385
v385 = v385.s8_exprF(ex_y)
#v385 = v385.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v385a = v385i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v385i.interleave(v385).hist_levels.prefetch
v385 = v385.adjustSize
v385 = v385.s8_toYV24      # 8 bit, ordered dither
v385 = v385.assumeFPS(18)
v385 = v385.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v385.prefetch
#adjustframerate

v386 = LSMASHVideoSource(dst_dir + "v386f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v386o = v386
v386 = v386.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v386i = v386
v386 = v386.s8_exprF(ex_y)
#v386 = v386.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v386a = v386i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v386i.interleave(v386).hist_levels.prefetch
v386 = v386.adjustSize
v386 = v386.s8_toYV24      # 8 bit, ordered dither
v386 = v386.assumeFPS(18)
v386 = v386.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v386.prefetch
#adjustframerate

v387 = LSMASHVideoSource(dst_dir + "v387f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v387o = v387
v387 = v387.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 2)    # start-frame fix (2026-12-25): frames before 2 take frame 2's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v387i = v387
v387 = v387.s8_exprF(ex_y)
#v387 = v387.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v387a = v387i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v387i.interleave(v387).hist_levels.prefetch
v387 = v387.adjustSize
v387 = v387.s8_toYV24      # 8 bit, ordered dither
v387 = v387.assumeFPS(18)
v387 = v387.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v387.prefetch
#adjustframerate

v388 = LSMASHVideoSource(dst_dir + "v388f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v388o = v388
v388 = v388.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v388i = v388
v388 = v388.s8_exprF(ex_y)
#v388 = v388.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v388a = v388i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v388i.interleave(v388).hist_levels.prefetch
v388 = v388.adjustSize
v388 = v388.s8_toYV24      # 8 bit, ordered dither
v388 = v388.assumeFPS(18)
v388 = v388.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v388.prefetch
#adjustframerate

v389 = LSMASHVideoSource(dst_dir + "v389f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v389o = v389
v389 = v389.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 3)    # start-frame fix (2026-12-25): frames before 3 take frame 3's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v389i = v389
v389 = v389.s8_exprF(ex_y)
#v389 = v389.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v389a = v389i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v389i.interleave(v389).hist_levels.prefetch
v389 = v389.adjustSize
v389 = v389.s8_toYV24      # 8 bit, ordered dither
v389 = v389.assumeFPS(18)
v389 = v389.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v389.prefetch
#adjustframerate

v390 = LSMASHVideoSource(dst_dir + "v390f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v390o = v390
v390 = v390.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v390i = v390
v390 = v390.s8_exprF(ex_y)
#v390 = v390.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v390a = v390i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v390i.interleave(v390).hist_levels.prefetch
v390 = v390.adjustSize
v390 = v390.s8_toYV24      # 8 bit, ordered dither
v390 = v390.assumeFPS(18)
v390 = v390.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v390.prefetch
#adjustframerate

v391 = LSMASHVideoSource(dst_dir + "v391f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v391o = v391
v391 = v391.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v391i = v391
v391 = v391.s8_exprF(ex_y)
#v391 = v391.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v391a = v391i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v391i.interleave(v391).hist_levels.prefetch
v391 = v391.adjustSize
v391 = v391.s8_toYV24      # 8 bit, ordered dither
v391 = v391.assumeFPS(18)
v391 = v391.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v391.prefetch
#adjustframerate

v392 = LSMASHVideoSource(dst_dir + "v392f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v392o = v392
v392 = v392.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 2)    # start-frame fix (2026-12-25): frames before 2 take frame 2's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v392i = v392
v392 = v392.s8_exprF(ex_y)
#v392 = v392.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v392a = v392i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v392i.interleave(v392).hist_levels.prefetch
v392 = v392.adjustSize
v392 = v392.s8_toYV24      # 8 bit, ordered dither
v392 = v392.assumeFPS(18)
v392 = v392.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v392.prefetch
#adjustframerate

v393 = LSMASHVideoSource(dst_dir + "v393f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v393o = v393
v393 = v393.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 2)    # start-frame fix (2026-12-25): frames before 2 take frame 2's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.1 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v393i = v393
v393 = v393.s8_exprF(ex_y)
#v393 = v393.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v393a = v393i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v393i.interleave(v393).hist_levels.prefetch
v393 = v393.adjustSize
v393 = v393.s8_toYV24      # 8 bit, ordered dither
v393 = v393.assumeFPS(18)
v393 = v393.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v393.prefetch
#adjustframerate

v394 = LSMASHVideoSource(dst_dir + "v394f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v394o = v394
v394 = v394.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 1)    # start-frame fix (2026-12-25): frames before 1 take frame 1's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.1 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v394i = v394
v394 = v394.s8_exprF(ex_y)
#v394 = v394.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v394a = v394i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v394i.interleave(v394).hist_levels.prefetch
v394 = v394.adjustSize
v394 = v394.s8_toYV24      # 8 bit, ordered dither
v394 = v394.assumeFPS(18)
v394 = v394.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v394.prefetch
#adjustframerate

v395 = LSMASHVideoSource(dst_dir + "v395f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v395o = v395
v395 = v395.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 2)    # start-frame fix (2026-12-25): frames before 2 take frame 2's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.1 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v395i = v395
v395 = v395.s8_exprF(ex_y)
#v395 = v395.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v395a = v395i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v395i.interleave(v395).hist_levels.prefetch
v395 = v395.adjustSize
v395 = v395.s8_toYV24      # 8 bit, ordered dither
v395 = v395.assumeFPS(18)
v395 = v395.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v395.prefetch
#adjustframerate

v396 = LSMASHVideoSource(dst_dir + "v396f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v396o = v396
v396 = v396.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.2 / G0^ 1.7 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v396i = v396
v396 = v396.s8_exprF(ex_y)
#v396 = v396.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v396a = v396i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v396i.interleave(v396).hist_levels.prefetch
v396 = v396.adjustSize
v396 = v396.s8_toYV24      # 8 bit, ordered dither
v396 = v396.assumeFPS(18)
v396 = v396.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v396.prefetch
#adjustframerate

v397 = LSMASHVideoSource(dst_dir + "v397f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v397o = v397
v397 = v397.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v397i = v397
v397 = v397.s8_exprF(ex_y)
#v397 = v397.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v397a = v397i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v397i.interleave(v397).hist_levels.prefetch
v397 = v397.adjustSize
v397 = v397.s8_toYV24      # 8 bit, ordered dither
v397 = v397.assumeFPS(18)
v397 = v397.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v397.prefetch
#adjustframerate

v398 = LSMASHVideoSource(dst_dir + "v398f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v398o = v398
v398 = v398.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, head = 1)    # start-frame fix (2026-12-25): frames before 1 take frame 1's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.2 / G0^ 1.7 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v398i = v398
v398 = v398.s8_exprF(ex_y)
#v398 = v398.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v398a = v398i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v398i.interleave(v398).hist_levels.prefetch
v398 = v398.adjustSize
v398 = v398.s8_toYV24      # 8 bit, ordered dither
v398 = v398.assumeFPS(18)
v398 = v398.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v398.prefetch
#adjustframerate

v399 = LSMASHVideoSource(dst_dir + "v399f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v399o = v399
v399 = v399.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v399i = v399
v399 = v399.s8_exprF(ex_y)
#v399 = v399.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v399a = v399i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v399i.interleave(v399).hist_levels.prefetch
v399 = v399.adjustSize
v399 = v399.s8_toYV24      # 8 bit, ordered dither
v399 = v399.assumeFPS(18)
v399 = v399.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v399.prefetch
#adjustframerate

v400 = LSMASHVideoSource(dst_dir + "v400f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v400o = v400
v400 = v400.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v400i = v400
v400 = v400.s8_exprF(ex_y)
#v400 = v400.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v400a = v400i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v400i.interleave(v400).hist_levels.prefetch
v400 = v400.adjustSize
v400 = v400.s8_toYV24      # 8 bit, ordered dither
v400 = v400.assumeFPS(18)
v400 = v400.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v400.prefetch
#adjustframerate

v401 = LSMASHVideoSource(dst_dir + "v401f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v401o = v401
v401 = v401.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v401i = v401
v401 = v401.s8_exprF(ex_y)
#v401 = v401.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v401a = v401i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v401i.interleave(v401).hist_levels.prefetch
v401 = v401.adjustSize
v401 = v401.s8_toYV24      # 8 bit, ordered dither
v401 = v401.assumeFPS(18)
v401 = v401.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v401.prefetch
#adjustframerate

v402 = LSMASHVideoSource(dst_dir + "v402f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v402o = v402
v402 = v402.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v402i = v402
v402 = v402.s8_exprF(ex_y)
#v402 = v402.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v402a = v402i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v402i.interleave(v402).hist_levels.prefetch
v402 = v402.adjustSize
v402 = v402.s8_toYV24      # 8 bit, ordered dither
v402 = v402.assumeFPS(18)
v402 = v402.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v402.prefetch
#adjustframerate

v403 = LSMASHVideoSource(dst_dir + "v403f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v403o = v403
v403 = v403.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v403i = v403
v403 = v403.s8_exprF(ex_y)
#v403 = v403.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v403a = v403i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v403i.interleave(v403).hist_levels.prefetch
v403 = v403.adjustSize
v403 = v403.s8_toYV24      # 8 bit, ordered dither
v403 = v403.assumeFPS(18)
v403 = v403.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v403.prefetch
#adjustframerate

v404 = LSMASHVideoSource(dst_dir + "v404f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v404o = v404
v404 = v404.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v404i = v404
v404 = v404.s8_exprF(ex_y)
#v404 = v404.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v404a = v404i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v404i.interleave(v404).hist_levels.prefetch
v404 = v404.adjustSize
v404 = v404.s8_toYV24      # 8 bit, ordered dither
v404 = v404.assumeFPS(18)
v404 = v404.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v404.prefetch
#adjustframerate

v405 = LSMASHVideoSource(dst_dir + "v405f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v405o = v405
v405 = v405.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v405i = v405
v405 = v405.s8_exprF(ex_y)
#v405 = v405.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v405a = v405i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v405i.interleave(v405).hist_levels.prefetch
v405 = v405.adjustSize
v405 = v405.s8_toYV24      # 8 bit, ordered dither
v405 = v405.assumeFPS(18)
v405 = v405.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v405.prefetch
#adjustframerate

v406 = LSMASHVideoSource(dst_dir + "v406f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v406o = v406
v406 = v406.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.9 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v406i = v406
v406 = v406.s8_exprF(ex_y)
#v406 = v406.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v406a = v406i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v406i.interleave(v406).hist_levels.prefetch
v406 = v406.adjustSize
v406 = v406.s8_toYV24      # 8 bit, ordered dither
v406 = v406.assumeFPS(18)
v406 = v406.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v406.prefetch
#adjustframerate

v407 = LSMASHVideoSource(dst_dir + "v407f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v407o = v407
v407 = v407.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.9 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v407i = v407
v407 = v407.s8_exprF(ex_y)
#v407 = v407.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v407a = v407i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v407i.interleave(v407).hist_levels.prefetch
v407 = v407.adjustSize
v407 = v407.s8_toYV24      # 8 bit, ordered dither
v407 = v407.assumeFPS(18)
v407 = v407.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v407.prefetch
#adjustframerate

v408 = LSMASHVideoSource(dst_dir + "v408f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v408o = v408
v408 = v408.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v408i = v408
v408 = v408.s8_exprF(ex_y)
#v408 = v408.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v408a = v408i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v408i.interleave(v408).hist_levels.prefetch
v408 = v408.adjustSize
v408 = v408.s8_toYV24      # 8 bit, ordered dither
v408 = v408.assumeFPS(18)
v408 = v408.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v408.prefetch
#adjustframerate

v409 = LSMASHVideoSource(dst_dir + "v409f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v409o = v409
v409 = v409.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v409i = v409
v409 = v409.s8_exprF(ex_y)
#v409 = v409.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v409a = v409i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v409i.interleave(v409).hist_levels.prefetch
v409 = v409.adjustSize
v409 = v409.s8_toYV24      # 8 bit, ordered dither
v409 = v409.assumeFPS(18)
v409 = v409.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v409.prefetch
#adjustframerate

v410 = LSMASHVideoSource(dst_dir + "v410f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v410o = v410
v410 = v410.s8_autoLevelsF(filterRadius=0, ignore_low=0.001, ignore_high=0.003, tail = 40)    # start-frame fix (2026-12-25): frames after 40 take frame 40's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.1 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
v410i = v410
v410 = v410.s8_exprF(ex_y)
#v410 = v410.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v410a = v410i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v410i.interleave(v410).hist_levels.prefetch
v410 = v410.adjustSize
v410 = v410.s8_toYV24      # 8 bit, ordered dither
v410 = v410.assumeFPS(18)
v410 = v410.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v410.prefetch
#adjustframerate

v411 = LSMASHVideoSource(dst_dir + "v411f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
#v411 = v411.autolevels(input_low = 0, output_low = 0, input_high = 255, output_high = 235, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
#b_ex = "z x 1.5 * > z y 1.5 * > & z x y + 2. / - 2. / z ?"
#add_width = 200
#v411 = v411.trim(105, -1).loop(v411.frameCount).crop(0, 0, -(v411.width - add_width), 0).stackHorizontal(v411)
#return v411.histogram.prefetch
v411o = v411
v411 = v411.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
#v411 = v411.AdjustColor(ou = +4, ov = +0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.3, gam_mac=true, b_expr=b_ex)#,\
#                       bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255",\
#                       redPoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255")
#return v411.hist_levels.prefetch
#v411 = v411.expr("x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "x", "x")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - 128. / * 1.5 / 128. * 128. + gy^ V 0.03 > gy y ?"
ex_v = "z" #ex_uv + "z 128. - 128. / * 1.5 / 128. * 128. + gz^ V 0.03 > gz z ?"
#                             V < P0 ? (V ^ G0) : (V > P1 ? (V ^ G1) : (V - P0) * D + P0)
#                     1     1 1     1      2      3      4      5   5     5 4 3     3    3
#v411 = expr(v411.extractY, v411.extractU, v411.extractV, "x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "y", "z", format = "YUV444P8")
v411i = v411
#v411 = v411.autolevels(filterRadius=9, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.)
v411 = v411.s8_exprF(ex_y)
#v411 = v411.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v411a = v411i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#v411 = v411.crop(add_width, 0, 0, 0)
#v411i = v411i.crop(add_width, 0, 0, 0)
#v411a = v411a.crop(add_width, 0, 0, 0)
#v411 = v411.autolevels(filterRadius=0, minRng=0, output_low = 8, output_high = 250, input_low = 0, input_high = 255, autolevel = false)
#v411 = v411.colorYUV(off_u = +2, off_v = -2)
#v411 = v411i
#return v411i.interleave(v411).hist_levels.prefetch
v411 = v411.adjustSize
v411 = v411.s8_toYV24      # 8 bit, ordered dither
v411 = v411.assumeFPS(18)
v411 = v411.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v411.prefetch
#adjustframerate

#******

*/