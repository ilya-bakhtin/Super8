import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v404 = LSMASHVideoSource(dst_dir + "v404d.mp4").ConvertToYV24()

v404d = v404
v404 = v404.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v404 = v404.Trim(0, 45) + v404d.Trim(46, -1) + v404.Trim(47, 0)     # frame 46 without the dust filter (user 2026-12-28,
# tests\2026-12-28-v404-f46): the only frame that shows the woman's head (an object near the lens covers her on 42-45 and 47);
# the filter took her head and dress pattern for one-frame dust and pasted the dark object over them
v404 = v404.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v404 = v404.ConvertBits(12, fulls = true, fulld = true)

last = v404
prefetch(6)

