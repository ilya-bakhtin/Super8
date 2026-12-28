import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v100 = LSMASHVideoSource(dst_dir + "v100d.mp4").ConvertToYV24()

v100d = v100
v100 = v100.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
# the ski poles keep the d inside these rectangles (user 2026-12-28, tests\2026-12-27-v274-poles): the dust filter broke them
v100 = v100.spotKeepRect(v100d, 27, 33, 1340, 800, 1490, 1120)    # the boy's pole beside his legs
v100 = v100.spotKeepRect(v100d, 39, 41, 870, 790, 920, 920)       # vertical pole
v100 = v100.spotKeepRect(v100d, 47, 51, 830, 900, 950, 1342)      # poles against the snow and in front of the coat
v100 = v100.spotKeepRect(v100d, 70, 72, 520, 770, 680, 1150)      # thin pole line along the coat edge
v100 = v100.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v100 = v100.ConvertBits(12, fulls = true, fulld = true)

last = v100
prefetch(6)

