import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v280 = LSMASHVideoSource(dst_dir + "v280d.mp4").ConvertToYV24()

v280d = v280
v280 = v280.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
# the man's coat buttons and half-repaired bright stripes keep the d inside these rectangles (user 2026-12-28,
# tests\2026-12-28-v280-buttons): the buttons move further between frames than the filter's neighbour search reaches, so it
# took them for one-frame dust in 19 frames of 41-80 and left halos around part-repaired stripes
v280 = v280.spotKeepRect(v280d, 40, 44, 680, 700, 860, 940)      # buttons (only to x 860: one-frame dirt on the boy's fur collar at x 873-909)
v280 = v280.spotKeepRect(v280d, 45, 62, 680, 700, 940, 940)      # buttons
v280 = v280.spotKeepRect(v280d, 63, 80, 450, 820, 800, 1342)     # buttons
v280 = v280.spotKeepRect(v280d, 45, 45, 700, 1040, 820, 1170)    # stripe of snow between the man's legs
v280 = v280.spotKeepRect(v280d, 45, 45, 1020, 1030, 1120, 1140)  # the boy's trouser edge
v280 = v280.spotKeepRect(v280d, 74, 74, 230, 1150, 330, 1342)    # bright stripes
v280 = v280.spotKeepRect(v280d, 77, 77, 100, 1150, 200, 1280)
v280 = v280.spotKeepRect(v280d, 78, 78, 50, 1190, 140, 1310)
v280 = v280.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v280 = v280.ConvertBits(12, fulls = true, fulld = true)

last = v280
prefetch(6)

