SetFilterMTMode("DEFAULT_MT_MODE", 2)
SetFilterMTMode("SVSuper",1)
SetFilterMTMode("SVAnalyse",1)
SetFilterMTMode("SVSmoothFps",1)
SetFilterMTMode("MaskUpdate", MT_SERIALIZED)

import("..\s8_functions.avs")
import("..\deflick_overlapped.avs")
import("..\gatehair.avs")    # top-left gate hair, v33-v41 (2026-12-25)

# Bottom-right gate hair, v57 frame 24 to v64 (2026-12-24; tests\2026-12-24-v57-hair on the NAS). The same hair that 065-096's
# deScratchMask2 removes from v65 on, with the same repair: DeScratch on the block (vertical, then horizontal pass), merged under
# the mask (0 = repair, 255 = keep). mask2.png (300 x 350, as in 065-096) at x = 1390 + dx, y = height - 350 + dy, the shift fitted
# per clip to its median frame; v57's own mask8.png (400 x 400 at x 1340, y height - 400), traced in its frames 84-141. Where a
# shifted window passes the frame bottom, the mask loses its bottom rows.
function deScratchHairBR(clip c, string mask_file, int x, int y)
{
    mask = imageSource(mask_file, end = c.frameCount - 1, fps = 18).convertToYV24
    mask = mask.levels(16, 1, 235, 0, 255, coring=false)
    over = y + mask.height - c.height
    mask = (over > 0) ? mask.crop(0, 0, 0, -over) : mask

    b = c.crop(x, y, mask.width, mask.height).extractY.convertToYV24
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnRight
    b = b.deScratch(mindif = 1, asym = 10, maxwidth = 15, minlen = 10, maxlen = 1000, blurlen = 6, maxangle = 45, modeY = 1)
    b = b.turnLeft
    b = b.colorYUV(off_y = -2)
    return c.deScratchBlock(in_mask = mask, in_block = b, x = x, w = mask.width, y = y, h = mask.height, blurlen = 6, maxangle = 45., slope = false)
}

#global s8_preview = "v33"    # preview with this master opened by itself: build only this clip ("all" = every clip; s8_want)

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
# 3570, 3853, 3870, 3878, 3889, 4215, 4227, 4240, 4245, 4364, 4379, 4401, 4525, 4604, 4714, 4774, 4807, 4838, 4873, 4889, #80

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
if (s8_want("v33")) {
v33 = full.trim(2368, 2429)
v33 = v33.crop(left + 30, top + 0, right + 30, bot + 0)
v33 = v33.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v33.trim(3, 0)
# top-left gate hair (gatehair.avs): loop over the sky (frames ~31-61), detected
v33 = v33.gateHair(v33.ExtractY().deHairGate(ScriptDir() + "deshake\v33.log", 0, 0, 960, 208, \
        Kd = 12, tr = 2))
#return v33.hist_levels
}

if (s8_want("v34")) {
v34 = full.trim(2430, 2477)
v34 = v34.crop(left + 30, top + 0, right + 30, bot + 0)
v34 = v34.trim(0, 1).deflickOverlapped(step = 200, radius = 1, toward_darkest = true, right2left = false) +\
      v34.trim(2, 0)
# top-left gate hair (gatehair.avs): knot and loop (frames 0-~30), detected; the knot as a thick blob in the rectangle bx, by, bw, bh
v34 = v34.gateHair(v34.ExtractY().deHairGate(ScriptDir() + "deshake\v34.log", 0, 0, 960, 208, \
        bx = 60, by = 0, bw = 460, bh = 90, cstatic = true, Kl = 36, klast = 30, frac = 0.5))
#return v34.hist_levels
}

if (s8_want("v35")) {
v35 = full.trim(2483, 2539)
v35 = v35.crop(left + 30, top + 0, right + 30, bot + 0)
v35 = v35.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v35.trim(3, 0)
# top-left gate hair (gatehair.avs): static V, mask moved with the film's weave (offsets measured per frame)
v35_soff = "8,-36 6,-36 -16,-36 -9,-31 9,-36 18,-32 -13,-36 1,-36 8,-36 4,-36 -11,-36 8,-30 8,-30 -10,-36 7,-19 8,-21 " + \
           "11,-17 12,-18 10,-29 13,-32 14,-21 5,-12 3,-8 -2,-6 -3,-1 -2,4 0,4 2,3 3,0 2,-4 0,-1 -4,1 " + \
           "-2,2 -5,0 -5,-5 -3,-5 -6,2 -7,8 -2,7 -1,7 -6,6 -7,3 -2,6 -4,7 -2,-1 -7,0 -6,-4 -4,-1 " + \
           "-3,-1 -4,0 -1,-4 -2,-2 -2,-11 -6,-6 -8,-8 -2,2 -4,-2"
v35 = v35.gateHair(v35.ExtractY().deHairGate(ScriptDir() + "deshake\v35.log", 0, 0, 960, 208, \
        smask = v35.gateHairMask(ScriptDir() + "..\hairV_ext.png"), detect = false, sthr = 0, soff = v35_soff))
#return v35.hist_levels
}

if (s8_want("v36")) {
v36 = full.trim(2540, 2606)
v36 = v36.crop(left + 30, top + 0, right + 30, bot + 0)
v36 = v36.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v36.trim(3, 0)
# top-left gate hair (gatehair.avs): static V, mask moved with the film's weave (offsets measured per frame)
v36_soff = "-3,8 -1,-3 0,0 2,-6 2,-3 3,-5 3,-8 0,-8 -3,-3 -3,-2 -4,-3 -3,-6 -1,1 3,-1 2,1 -2,1 " + \
           "-4,0 2,-9 -4,-12 -4,-15 -7,-6 -6,-15 -5,-16 0,-11 -1,0 6,-1 4,-6 5,-8 5,1 0,-14 -23,-33 0,-5 " + \
           "19,13 -1,-9 2,-8 1,-13 3,-4 3,-12 4,-9 4,-11 4,0 3,-10 3,-6 4,-4 7,0 9,0 7,0 7,-1 " + \
           "4,-3 3,-6 1,-5 2,-9 -1,-3 1,-9 0,-1 0,-13 0,0 -1,1 -2,1 0,-6 0,0 0,0 -4,4 -4,4 " + \
           "-4,4 -4,10 -4,4"
v36 = v36.gateHair(v36.ExtractY().deHairGate(ScriptDir() + "deshake\v36.log", 0, 0, 960, 208, \
        smask = v36.gateHairMask(ScriptDir() + "..\hairV_ext.png"), detect = false, sthr = 0, soff = v36_soff))
#return v36.hist_levels
}

if (s8_want("v37")) {
v37 = full.trim(2607, 2634)
v37 = v37.crop(left + 30, top + 0, right + 30, bot + 0)
v37 = v37.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v37.trim(3, 0)
# top-left gate hair (gatehair.avs): static V over dark branches, fixed mask (light patches in some frames, accepted 2026-12-25)
v37 = v37.gateHair(v37.ExtractY().deHairGate(ScriptDir() + "deshake\v37.log", 0, 0, 960, 208, \
        smask = v37.gateHairMask(ScriptDir() + "..\hairV.png"), detect = false, sthr = 0))
#return v37.hist_levels
}

if (s8_want("v38")) {
v38 = full.trim(2635, 2702)
v38 = v38.crop(left + 30, top + 0, right + 30, bot + 0)
v38 = v38.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v38.trim(3, 0)
# top-left gate hair (gatehair.avs): static V, mask moved with the film's weave (offsets measured per frame)
v38_soff = "-3,-8 -2,0 -1,-2 0,-7 1,-4 3,-2 3,0 4,-1 4,-4 6,-2 5,-4 6,0 7,-8 7,-1 7,-4 6,-6 " + \
           "5,-9 3,-5 2,-6 1,-7 -2,-2 0,3 -1,-3 1,-1 2,-3 3,4 0,0 1,6 -1,6 -2,-5 -2,2 -2,10 " + \
           "-2,4 0,6 1,4 3,7 2,-4 1,-3 2,5 0,4 -2,1 -2,0 -3,-4 -1,4 0,1 1,0 3,1 2,-5 " + \
           "2,-1 3,2 1,-7 0,1 -1,0 0,0 0,-5 2,0 3,3 3,9 1,5 1,9 1,5 -1,9 -2,10 -3,16 " + \
           "-3,10 -3,9 -2,13 -1,13"
v38 = v38.gateHair(v38.ExtractY().deHairGate(ScriptDir() + "deshake\v38.log", 0, 0, 960, 208, \
        smask = v38.gateHairMask(ScriptDir() + "..\hairV_ext.png"), detect = false, sthr = 0, soff = v38_soff))
#return v38.hist_levels
}

if (s8_want("v39")) {
v39 = full.trim(2703, 2747)
v39 = v39.crop(left + 30, top + 0, right + 30, bot + 0)
v39 = v39.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v39.trim(3, 0)
# top-left gate hair (gatehair.avs): static V, mask moved with the film's weave (offsets measured per frame)
v39_soff = "-2,5 -2,4 -1,-2 -2,2 -2,-5 -2,-5 -2,-4 0,-6 0,-8 2,0 4,-1 3,5 1,-1 1,2 -3,-5 -4,-1 " + \
           "-2,-4 -1,5 2,-8 5,-1 6,-2 5,0 4,-3 4,5 2,2 -1,-1 -2,-5 -3,-4 -3,-4 -2,-3 0,-8 1,-2 " + \
           "-1,-9 -1,-9 -2,-1 -3,-8 -4,-7 -4,-3 -4,-8 -1,1 0,1 3,1 5,3 4,7 5,0"
v39 = v39.gateHair(v39.ExtractY().deHairGate(ScriptDir() + "deshake\v39.log", 0, 0, 960, 208, \
        smask = v39.gateHairMask(ScriptDir() + "..\hairV_ext.png"), detect = false, sthr = 0, soff = v39_soff))
#return v39.hist_levels
}

if (s8_want("v40")) {
v40 = full.trim(2748, 2776)
v40 = v40.crop(left + 30, top + 0, right + 30, bot + 0)
v40 = v40.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v40.trim(3, 0)
# top-left gate hair (gatehair.avs): static V, mask moved with the film's weave (offsets measured per frame)
v40_soff = "4,-6 1,-5 2,-11 0,-16 2,-8 4,-7 5,5 7,1 6,-7 4,-7 2,-2 -1,-12 -3,-6 -6,-15 -6,-5 -5,-14 " + \
           "-3,-7 -2,-2 0,2 -1,0 -2,-3 0,-16 -3,-4 -3,-5 -3,-8 -4,-1 -4,-2 -3,0 -2,2"
v40 = v40.gateHair(v40.ExtractY().deHairGate(ScriptDir() + "deshake\v40.log", 0, 0, 960, 208, \
        smask = v40.gateHairMask(ScriptDir() + "..\hairV_ext.png"), detect = false, sthr = 0, soff = v40_soff))
#return v40.hist_levels
}

if (s8_want("v41")) {
v41 = full.trim(2777, 2845)
v41 = v41.crop(left + 30, top + 0, right + 30, bot + 0)
v41 = v41.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v41.trim(3, 0)
# top-left gate hair (gatehair.avs): static V until frame 4 (frame 4: comes loose, senv), gone from frame 5 (the offsets from frame 5
# on are unused: one per frame is required)
v41_soff = "-1,7 -2,-1 0,-5 0,4 3,-21 14,-36 -19,-33 16,-36 7,-22 -6,22 19,-26 24,-24 22,-11 19,-21 4,4 -10,23 " + \
           "-21,-7 -4,14 3,16 -10,-8 -19,2 -13,-36 21,14 -9,-19 -14,-36 -13,-36 -5,7 17,-22 6,-23 1,-21 -2,-36 16,-31 " + \
           "-3,-36 6,-18 -4,-16 0,-16 -13,-32 3,-35 -2,-21 -7,-36 10,-20 4,-36 4,-33 21,-18 -12,-36 -8,-36 -3,-36 -16,-36 " + \
           "-12,-35 0,-34 -7,20 -19,-36 -11,-6 -16,-17 1,4 12,21 12,5 -13,-36 16,27 4,21 6,-36 19,-36 16,-19 -19,10 " + \
           "8,-24 -5,-35 -10,-36 -6,6 -5,25"
v41 = v41.gateHair(v41.ExtractY().deHairGate(ScriptDir() + "deshake\v41.log", 0, 0, 960, 208, \
        smask = v41.gateHairMask(ScriptDir() + "..\hairV_ext.png"), sthr = 8, soff = v41_soff, detect = false, senv = 32, sth = 10), last = 4)
#return v41.hist_levels
}

if (s8_want("v42")) {
v42 = full.trim(2846, 2860)
v42 = v42.crop(left + 30, top + 0, right + 30, bot + 0)
v42 = v42.trim(0, 1) +\
      v42.trim(2, -1).colorYUV(off_y = 8) +\
      v42.trim(3, -1).colorYUV(off_y = 10) +\
      v42.trim(4, -1).colorYUV(off_y = 12) +\
      v42.trim(5, -1).colorYUV(off_y = 20) +\
      v42.trim(6, 13).colorYUV(off_y = 16) +\
      v42.trim(14, 0)
v42 = v42.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v42.trim(3, 0)
#return v42.hist_levels
}

if (s8_want("v43")) {
v43 = full.trim(2861, 2937)
v43 = v43.crop(left + 30, top + 0, right + 30, bot + 0)
v43 = v43.trim(0, 3) +\
      v43.trim(4, -1).colorYUV(off_y = 16) +\
      v43.trim(5, -1).colorYUV(off_y = 10, gain_y = 100) +\
      v43.trim(6, -1).colorYUV(off_y = 16) +\
      v43.trim(7, 12) +\
      v43.trim(13, -1).colorYUV(off_y = 8) +\
      v43.trim(14, 0)
v43 = v43.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v43.trim(3, 0)
#return v43.hist_levels
}

if (s8_want("v44")) {
v44 = full.trim(2938, 2951)
v44 = v44.crop(left + 30, top + 0, right + 30, bot + 0)
v44 = v44.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v44.trim(3, 0)
#return v44.hist_levels
}

if (s8_want("v45")) {
v45 = full.trim(2952, 2963)
v45 = v45.crop(left + 30, top + 0, right + 30, bot + 0)
v45 = v45.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v45.trim(3, 0).colorYUV(off_y = 8)
#return v45.hist_levels
}

if (s8_want("v46")) {
v46 = full.trim(2964, 3024)
v46 = v46.crop(left + 30, top + 0, right + 30, bot + 0)
v46 = v46.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v46.trim(3, 0)
#return v46.hist_levels
}

if (s8_want("v47")) {
v47 = full.trim(3025, 3108)
v47 = v47.crop(left + 30, top + 0, right + 30, bot + 0)
v47 = v47.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v47.trim(3, 0)
#return v47.hist_levels
}

if (s8_want("v48")) {
v48 = full.trim(3109, 3161)    # was 3162: a torn splice (bottom quarter broken, white tears; seiki15 review 2026-12-21)
v48 = v48.crop(left + 30, top + 0, right + 30, bot + 0)
v48 = v48.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v48.trim(3, 0)
#return v48.hist_levels
}

if (s8_want("v49")) {
v49 = full.trim(3163, 3199)
#v49 = v49.crop(left + 30, top + 0, right + 30, bot + 0)
v49 = v49.animate(0, 24, "crop", left + 50, top + 0, right + 50, bot + 0, left + 30, top + 0, right + 30, bot + 0)
#v49 = v49.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
#      v49.trim(3, 0)
v49 = v49.deScratchBlock(x = 1110, w = 70)
#return v49.hist_levels
}

if (s8_want("v50")) {
v50 = full.trim(3200, 3239)
v50 = v50.crop(left + 30, top + 0, right + 30, bot + 0)
v50 = v50.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v50.trim(4, 0)
v50 = v50.deScratchBlock
#return v50.hist_levels
}

if (s8_want("v51")) {
v51 = full.trim(3240, 3271)
v51 = v51.crop(left + 30, top + 0, right + 30, bot + 0)
v51 = v51.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v51.trim(4, 0)
v51 = v51.deScratchBlock
#return v51.hist_levels
}

if (s8_want("v52")) {
v52 = full.trim(3272, 3295)
v52 = v52.crop(left + 30, top + 0, right + 30, bot + 0)
v52 = v52.deflickOverlapped(step = 100, radius = 1, toward_darkest = true, right2left = false).trim(0, 2) +\
      v52.trim(3, 0)
v52 = v52.deScratchBlock
#return v52.hist_levels
}

if (s8_want("v53")) {
v53 = full.trim(3296, 3312)
v53 = v53.crop(left + 30, top + 0, right + 30, bot + 0)
v53 = v53.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v53.trim(4, 0)
v53 = v53.deScratchBlock
#return v53.hist_levels
}

if (s8_want("v54")) {
v54 = full.trim(3313, 3321)
v54 = v54.crop(left + 30, top + 0, right + 30, bot + 0)
v54 = v54.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v54.trim(4, 0)
v54 = v54.deScratchBlock
#return v54.hist_levels
}

if (s8_want("v55")) {
v55 = full.trim(3322, 3348)
v55 = v55.crop(left + 30, top + 0, right + 30, bot + 0)
v55 = v55.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v55.trim(4, -1) +\
      v55.trim(5, 9).deflickOverlappedInc(step = 100, toward_darkest = true, right2left = false) +\
      v55.trim(10, 17) +\
      v55.trim(18, 20).deflickOverlappedInc(step = 100, toward_darkest = true, right2left = false) +\
      v55.trim(21, 0)
v55 = v55.deScratchBlock
#return v55.hist_levels
}

if (s8_want("v56")) {
v56 = full.trim(3349, 3386)
v56 = v56.crop(left + 30, top + 0, right + 30, bot + 0)
v56 = v56.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v56.trim(4, 0)
v56 = v56.deScratchBlock#.interleave(v56.deScratchBlock(blurlen = 6))
#return v56.hist_levels
}

if (s8_want("v57")) {
v57 = full.trim(3400, 3542)
v57 = v57.crop(left + 30, top + 0, right + 30, bot + 0)
v57 = v57.trim(1, 12).deFlickOverlappedBck(step = 200, toward_darkest = true, right2left = false) +\
      v57.trim(13, 135) +\
      v57.trim(136, 140).deflickOverlappedInc(step = 100, toward_darkest = true, right2left = false) +\
      v57.trim(141, 0)
v57 = v57.deScratchBlock#.interleave(v57.deScratchBlock(blurlen = 6))
v57 = v57.trim(0, 23) + v57.trim(24, 0).deScratchHairBR("..\mask8.png", 1340, v57.height - 400)    # gate hair from frame 24 (settled from 25)
#return v57.hist_levels
}

if (s8_want("v58")) {
v58 = full.trim(3543, 3560)
v58 = v58.crop(left + 30, top + 0, right + 30, bot + 0)
v58 = v58.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v58.trim(4, 0)
v58 = v58.deScratchBlock
v58 = v58.deScratchHairBR("..\mask2.png", 1390 + 1, v58.height - 350 + 4)    # bottom-right gate hair
#return v58.hist_levels
}

if (s8_want("v59")) {
v59 = full.trim(3562, 3569)
v59 = v59.crop(left + 30, top + 0, right + 30, bot + 0)
v59 = v59.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v59.trim(4, 0)
v59 = v59.deScratchBlock
v59 = v59.deScratchHairBR("..\mask2.png", 1390 - 3, v59.height - 350 - 2)    # bottom-right gate hair
#return v59.hist_levels
}

if (s8_want("v60")) {
v60 = full.trim(3570, 3851)
v60 = v60.crop(left + 30, top + 0, right + 30, bot + 0)
v60 = v60.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v60.trim(4, 51) +\
      v60.trim(52, 57).deflickOverlappedInc(step = 100, toward_darkest = true, right2left = false) +\
      v60.trim(58, 152) +\
      v60.trim(153, -1).colorYUV(off_y = -44) +\
      v60.trim(154, -1).colorYUV(off_y = -16) +\
      v60.trim(155, 158) +\
      v60.trim(159, 164).deflickOverlappedInc(step = 50, width = 200, toward_darkest = true, right2left = false) +\
      v60.trim(165, 0)
v60 = v60.deScratchBlock
v60 = v60.deScratchHairBR("..\mask2.png", 1390 + 1, v60.height - 350 + 3)    # bottom-right gate hair
#return v60.hist_levels
}

if (s8_want("v61")) {
v61 = full.trim(3853, 3869)
v61 = v61.crop(left + 30, top + 0, right + 30, bot + 0)
v61 = v61.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v61.trim(4, 0)
v61 = v61.deScratchBlock
v61 = v61.deScratchHairBR("..\mask2.png", 1390, v61.height - 350)    # bottom-right gate hair
#return v61.hist_levels
}

if (s8_want("v62")) {
v62 = full.trim(3870, 3877)
v62 = v62.crop(left + 30, top + 0, right + 30, bot + 0)
v62 = v62.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
      v62.trim(4, v62.frameCount - 3) +\
      v62.trim(v62.frameCount - 2, -1).colorYUV(off_y = -16) +\
      v62.trim(v62.frameCount - 1, 0).colorYUV(off_y = -30)
v62 = v62.deScratchBlock
v62 = v62.deScratchHairBR("..\mask2.png", 1390 - 1, v62.height - 350 + 11)    # bottom-right gate hair
#return v62.hist_levels
}

if (s8_want("v63")) {
v63 = full.trim(3878, 3888)
v63 = v63.crop(left + 30, top + 14, right + 30, bot + 14)    # was top / bot + 0: a dark frame line with a bright edge in scan rows 94-105 (2026-12-21)
v63 = v63.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
     v63.trim(4, 0)
v63 = v63.deScratchBlock
v63 = v63.deScratchHairBR("..\mask2.png", 1390 - 7, v63.height - 350 - 10)    # bottom-right gate hair (crop top + 14)
#return v63.hist_levels
}

# 3570, 3853, 3870, 3878, 3889, 4215, 4227, 4240, 4245, 4364, 4379, 4401, 4525, 4604, 4714, 4774, 4807, 4838, 4873, 4889, #80
if (s8_want("v64")) {
v64 = full.trim(3889, 4214)
v64 = v64.crop(left + 44, top + 0, right + 44, bot + 0)    # was + 60: a bright band in scan x 1988-2004 at the right edge (2026-12-21)
v64 = v64.deflickOverlapped(step = 100, radius = 3, toward_darkest = true, right2left = false).trim(0, 3) +\
     v64.trim(4, 0)
v64 = v64.deScratchBlock(x = 1096)    # was 1080 with the crop at + 60: the same scan position
v64 = v64.deScratchHairBR("..\mask2.png", 1390 - 14, v64.height - 350 - 2)    # bottom-right gate hair (crop left + 44)
#return v64.hist_levels
}
#global filter16 = true

import("..\common.avs")

/*

#******

# 33

v33 = LSMASHVideoSource(dst_dir + "v33f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v33o = v33
v33 = v33.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v33i = v33
v33 = v33.s8_exprF(ex_y)
#v33 = v33.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v33a = v33i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v33i.interleave(v33).hist_levels.prefetch
v33 = v33.adjustSize
v33 = v33.s8_toYV24      # 8 bit, ordered dither
v33 = v33.assumeFPS(18)
v33 = v33.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v33.prefetch
#adjustframerate

v34 = LSMASHVideoSource(dst_dir + "v34f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v34o = v34
v34 = v34.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v34i = v34
v34 = v34.s8_exprF(ex_y)
#v34 = v34.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v34a = v34i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v34i.interleave(v34).hist_levels.prefetch
v34 = v34.adjustSize
v34 = v34.s8_toYV24      # 8 bit, ordered dither
v34 = v34.assumeFPS(18)
v34 = v34.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v34.prefetch
#adjustframerate

v35 = LSMASHVideoSource(dst_dir + "v35f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v35o = v35
v35 = v35.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v35i = v35
v35 = v35.s8_exprF(ex_y)
#v35 = v35.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v35a = v35i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v35i.interleave(v35).hist_levels.prefetch
v35 = v35.adjustSize
v35 = v35.s8_toYV24      # 8 bit, ordered dither
v35 = v35.assumeFPS(18)
v35 = v35.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v35.prefetch
#adjustframerate

v36 = LSMASHVideoSource(dst_dir + "v36f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v36o = v36
v36 = v36.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v36i = v36
v36 = v36.s8_exprF(ex_y)
#v36 = v36.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v36a = v36i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v36i.interleave(v36).hist_levels.prefetch
v36 = v36.adjustSize
v36 = v36.s8_toYV24      # 8 bit, ordered dither
v36 = v36.assumeFPS(18)
v36 = v36.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v36.prefetch
#adjustframerate

v37 = LSMASHVideoSource(dst_dir + "v37f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v37o = v37
v37 = v37.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v37i = v37
v37 = v37.s8_exprF(ex_y)
#v37 = v37.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v37a = v37i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v37i.interleave(v37).hist_levels.prefetch
v37 = v37.adjustSize
v37 = v37.s8_toYV24      # 8 bit, ordered dither
v37 = v37.assumeFPS(18)
v37 = v37.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v37.prefetch
#adjustframerate

v38 = LSMASHVideoSource(dst_dir + "v38f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v38o = v38
v38 = v38.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v38i = v38
v38 = v38.s8_exprF(ex_y)
#v38 = v38.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v38a = v38i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v38i.interleave(v38).hist_levels.prefetch
v38 = v38.adjustSize
v38 = v38.s8_toYV24      # 8 bit, ordered dither
v38 = v38.assumeFPS(18)
v38 = v38.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v38.prefetch
#adjustframerate

v39 = LSMASHVideoSource(dst_dir + "v39f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v39o = v39
v39 = v39.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v39i = v39
v39 = v39.s8_exprF(ex_y)
#v39 = v39.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v39a = v39i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v39i.interleave(v39).hist_levels.prefetch
v39 = v39.adjustSize
v39 = v39.s8_toYV24      # 8 bit, ordered dither
v39 = v39.assumeFPS(18)
v39 = v39.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v39.prefetch
#adjustframerate

v40 = LSMASHVideoSource(dst_dir + "v40f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v40o = v40
v40 = v40.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v40i = v40
v40 = v40.s8_exprF(ex_y)
#v40 = v40.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v40a = v40i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v40i.interleave(v40).hist_levels.prefetch
v40 = v40.adjustSize
v40 = v40.s8_toYV24      # 8 bit, ordered dither
v40 = v40.assumeFPS(18)
v40 = v40.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v40.prefetch
#adjustframerate

v41 = LSMASHVideoSource(dst_dir + "v41f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v41o = v41
v41 = v41.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v41i = v41
v41 = v41.s8_exprF(ex_y)
#v41 = v41.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v41a = v41i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v41i.interleave(v41).hist_levels.prefetch
v41 = v41.adjustSize
v41 = v41.s8_toYV24      # 8 bit, ordered dither
v41 = v41.assumeFPS(18)
v41 = v41.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v41.prefetch
#adjustframerate

v42 = LSMASHVideoSource(dst_dir + "v42f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v42o = v42
v42 = v42.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v42i = v42
v42 = v42.s8_exprF(ex_y)
#v42 = v42.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v42a = v42i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v42i.interleave(v42).hist_levels.prefetch
v42 = v42.adjustSize
v42 = v42.s8_toYV24      # 8 bit, ordered dither
v42 = v42.assumeFPS(18)
v42 = v42.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v42.prefetch
#adjustframerate

v43 = LSMASHVideoSource(dst_dir + "v43f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v43o = v43
v43 = v43.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v43i = v43
v43 = v43.s8_exprF(ex_y)
#v43 = v43.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v43a = v43i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v43i.interleave(v43).hist_levels.prefetch
v43 = v43.adjustSize
v43 = v43.s8_toYV24      # 8 bit, ordered dither
v43 = v43.assumeFPS(18)
v43 = v43.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v43.prefetch
#adjustframerate

v44 = LSMASHVideoSource(dst_dir + "v44f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v44o = v44
v44 = v44.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v44i = v44
v44 = v44.s8_exprF(ex_y)
#v44 = v44.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v44a = v44i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v44i.interleave(v44).hist_levels.prefetch
v44 = v44.adjustSize
v44 = v44.s8_toYV24      # 8 bit, ordered dither
v44 = v44.assumeFPS(18)
v44 = v44.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v44.prefetch
#adjustframerate

v45 = LSMASHVideoSource(dst_dir + "v45f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v45o = v45
v45 = v45.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v45i = v45
v45 = v45.s8_exprF(ex_y)
#v45 = v45.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v45a = v45i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v45i.interleave(v45).hist_levels.prefetch
v45 = v45.adjustSize
v45 = v45.s8_toYV24      # 8 bit, ordered dither
v45 = v45.assumeFPS(18)
v45 = v45.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v45.prefetch
#adjustframerate

v46 = LSMASHVideoSource(dst_dir + "v46f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v46o = v46
v46 = v46.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v46i = v46
v46 = v46.s8_exprF(ex_y)
#v46 = v46.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v46a = v46i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v46i.interleave(v46).hist_levels.prefetch
v46 = v46.adjustSize
v46 = v46.s8_toYV24      # 8 bit, ordered dither
v46 = v46.assumeFPS(18)
v46 = v46.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v46.prefetch
#adjustframerate

v47 = LSMASHVideoSource(dst_dir + "v47f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v47o = v47
v47 = v47.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v47i = v47
v47 = v47.s8_exprF(ex_y)
#v47 = v47.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v47a = v47i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v47i.interleave(v47).hist_levels.prefetch
v47 = v47.adjustSize
v47 = v47.s8_toYV24      # 8 bit, ordered dither
v47 = v47.assumeFPS(18)
v47 = v47.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v47.prefetch
#adjustframerate

v48 = LSMASHVideoSource(dst_dir + "v48f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v48o = v48
v48 = v48.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v48i = v48
v48 = v48.s8_exprF(ex_y)
#v48 = v48.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v48a = v48i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v48i.interleave(v48).hist_levels.prefetch
v48 = v48.adjustSize
v48 = v48.s8_toYV24      # 8 bit, ordered dither
v48 = v48.assumeFPS(18)
v48 = v48.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v48.prefetch
#adjustframerate

v49 = LSMASHVideoSource(dst_dir + "v49f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v49o = v49
v49 = v49.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v49i = v49
v49 = v49.s8_exprF(ex_y)
#v49 = v49.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v49a = v49i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v49i.interleave(v49).hist_levels.prefetch
v49 = v49.adjustSize
v49 = v49.s8_toYV24      # 8 bit, ordered dither
v49 = v49.assumeFPS(18)
v49 = v49.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v49.prefetch
#adjustframerate

v50 = LSMASHVideoSource(dst_dir + "v50f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v50o = v50
v50 = v50.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v50i = v50
v50 = v50.s8_exprF(ex_y)
#v50 = v50.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v50a = v50i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v50i.interleave(v50).hist_levels.prefetch
v50 = v50.adjustSize
v50 = v50.s8_toYV24      # 8 bit, ordered dither
v50 = v50.assumeFPS(18)
v50 = v50.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v50.prefetch
#adjustframerate

v51 = LSMASHVideoSource(dst_dir + "v51f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v51o = v51
v51 = v51.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v51i = v51
v51 = v51.s8_exprF(ex_y)
#v51 = v51.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v51a = v51i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v51i.interleave(v51).hist_levels.prefetch
v51 = v51.adjustSize
v51 = v51.s8_toYV24      # 8 bit, ordered dither
v51 = v51.assumeFPS(18)
v51 = v51.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v51.prefetch
#adjustframerate

v52 = LSMASHVideoSource(dst_dir + "v52f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v52o = v52
v52 = v52.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v52i = v52
v52 = v52.s8_exprF(ex_y)
#v52 = v52.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v52a = v52i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v52i.interleave(v52).hist_levels.prefetch
v52 = v52.adjustSize
v52 = v52.s8_toYV24      # 8 bit, ordered dither
v52 = v52.assumeFPS(18)
v52 = v52.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v52.prefetch
#adjustframerate

v53 = LSMASHVideoSource(dst_dir + "v53f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v53o = v53
v53 = v53.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v53i = v53
v53 = v53.s8_exprF(ex_y)
#v53 = v53.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v53a = v53i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v53i.interleave(v53).hist_levels.prefetch
v53 = v53.adjustSize
v53 = v53.s8_toYV24      # 8 bit, ordered dither
v53 = v53.assumeFPS(18)
v53 = v53.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v53.prefetch
#adjustframerate

v54 = LSMASHVideoSource(dst_dir + "v54f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v54o = v54
v54 = v54.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v54i = v54
v54 = v54.s8_exprF(ex_y)
#v54 = v54.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v54a = v54i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v54i.interleave(v54).hist_levels.prefetch
v54 = v54.adjustSize
v54 = v54.s8_toYV24      # 8 bit, ordered dither
v54 = v54.assumeFPS(18)
v54 = v54.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v54.prefetch
#adjustframerate

v55 = LSMASHVideoSource(dst_dir + "v55f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v55o = v55
v55 = v55.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v55i = v55
v55 = v55.s8_exprF(ex_y)
#v55 = v55.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v55a = v55i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v55i.interleave(v55).hist_levels.prefetch
v55 = v55.adjustSize
v55 = v55.s8_toYV24      # 8 bit, ordered dither
v55 = v55.assumeFPS(18)
v55 = v55.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v55.prefetch
#adjustframerate

v56 = LSMASHVideoSource(dst_dir + "v56f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v56o = v56
v56 = v56.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v56i = v56
v56 = v56.s8_exprF(ex_y)
#v56 = v56.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v56a = v56i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v56i.interleave(v56).hist_levels.prefetch
v56 = v56.adjustSize
v56 = v56.s8_toYV24      # 8 bit, ordered dither
v56 = v56.assumeFPS(18)
v56 = v56.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v56.prefetch
#adjustframerate

v57 = LSMASHVideoSource(dst_dir + "v57f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v57o = v57
v57 = v57.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v57i = v57
v57 = v57.s8_exprF(ex_y)
#v57 = v57.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v57a = v57i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v57i.interleave(v57).hist_levels.prefetch
v57 = v57.adjustSize
v57 = v57.s8_toYV24      # 8 bit, ordered dither
v57 = v57.assumeFPS(18)
v57 = v57.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v57.prefetch
#adjustframerate

v58 = LSMASHVideoSource(dst_dir + "v58f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v58o = v58
v58 = v58.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v58i = v58
v58 = v58.s8_exprF(ex_y)
#v58 = v58.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v58a = v58i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v58i.interleave(v58).hist_levels.prefetch
v58 = v58.adjustSize
v58 = v58.s8_toYV24      # 8 bit, ordered dither
v58 = v58.assumeFPS(18)
v58 = v58.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v58.prefetch
#adjustframerate

v59 = LSMASHVideoSource(dst_dir + "v59f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v59o = v59
v59 = v59.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v59i = v59
v59 = v59.s8_exprF(ex_y)
#v59 = v59.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v59a = v59i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v59i.interleave(v59).hist_levels.prefetch
v59 = v59.adjustSize
v59 = v59.s8_toYV24      # 8 bit, ordered dither
v59 = v59.assumeFPS(18)
v59 = v59.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v59.prefetch
#adjustframerate

v60 = LSMASHVideoSource(dst_dir + "v60f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v60o = v60
v60 = v60.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v60i = v60
v60 = v60.s8_exprF(ex_y)
#v60 = v60.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v60a = v60i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v60i.interleave(v60).hist_levels.prefetch
v60 = v60.adjustSize
v60 = v60.s8_toYV24      # 8 bit, ordered dither
v60 = v60.assumeFPS(18)
v60 = v60.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v60.prefetch
#adjustframerate

v61 = LSMASHVideoSource(dst_dir + "v61f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
#b_ex = "z x 1.5 * > z y 1.5 * > & z x y + 2. / - 2. / z ?"
v61o = v61
v61 = v61.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v61i = v61
v61 = v61.s8_exprF(ex_y)
#v61 = v61.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v61a = v61i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v61i.interleave(v61).hist_levels.prefetch
v61 = v61.adjustSize
v61 = v61.s8_toYV24      # 8 bit, ordered dither
v61 = v61.assumeFPS(18)
v61 = v61.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v61.prefetch
#adjustframerate

v62 = LSMASHVideoSource(dst_dir + "v62f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v62o = v62
v62 = v62.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v62i = v62
v62 = v62.s8_exprF(ex_y)
#v62 = v62.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v62a = v62i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v62i.interleave(v62).hist_levels.prefetch
v62 = v62.adjustSize
v62 = v62.s8_toYV24      # 8 bit, ordered dither
v62 = v62.assumeFPS(18)
v62 = v62.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v62.prefetch
#adjustframerate

v63 = LSMASHVideoSource(dst_dir + "v63f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v63o = v63
v63 = v63.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v63i = v63
v63 = v63.s8_exprF(ex_y)
#v63 = v63.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v63a = v63i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v63i.interleave(v63).hist_levels.prefetch
v63 = v63.adjustSize
v63 = v63.s8_toYV24      # 8 bit, ordered dither
v63 = v63.assumeFPS(18)
v63 = v63.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v63.prefetch
#adjustframerate

v64 = LSMASHVideoSource(dst_dir + "v64f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
#v64 = v64.autolevels(input_low = 0, output_low = 8, input_high = 247, output_high = 255, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
#b_ex = "z x 1.5 * > z y 1.5 * > & z x y + 2. / - 2. / z ?"
#add_width = 200
#v64 = v64.trim(105, -1).loop(v64.frameCount).crop(0, 0, -(v64.width - add_width), 0).stackHorizontal(v64)
#return v64.histogram.prefetch
v64o = v64
v64 = v64.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003)
#v64 = v64.AdjustColor(ou = -4, ov = -0, x=500, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.3, gam_mac=true, b_expr=b_ex)#,\
#                      bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 130,130, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255",\
#                      redPoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 130,130, 150,150, 170,170, 180,180, 200,200, 220,220, 255,255")
#return v64.hist_levels.prefetch
#v64 = v64.expr("x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "x", "x")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
#                             V < P0 ? (V ^ G0) : (V > P1 ? (V ^ G1) : (V - P0) * D + P0)
#                     1     1 1     1      2      3      4      5   5     5 4 3     3    3
#v64 = expr(v64.extractY, v64.extractU, v64.extractV, "x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "y", "z", format = "YUV444P8")
v64i = v64
v64 = v64.s8_exprF(ex_y)
#v64 = v64.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v64a = v64i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#v64 = v64.crop(add_width, 0, 0, 0)
#v64i = v64i.crop(add_width, 0, 0, 0)
#v64a = v64a.crop(add_width, 0, 0, 0)
#v64 = v64.autolevels(filterRadius=0, minRng=0, output_low = 8, output_high = 250, input_low = 0, input_high = 255, autolevel = false)
#v64 = v64.colorYUV(off_u = +2, off_v = -0)
#v64 = v64i
#return v64i.interleave(v64).hist_levels.prefetch
v64 = v64.adjustSize
v64 = v64.s8_toYV24      # 8 bit, ordered dither
v64 = v64.assumeFPS(18)
v64 = v64.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v64.prefetch
#adjustframerate

#******
*/