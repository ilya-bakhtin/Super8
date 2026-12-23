import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v410 = LSMASHVideoSource(dst_dir + "v410d.mp4").ConvertToYV24()

v410 = v410.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v410 = v410.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v410 = v410.ConvertBits(12, fulls = true, fulld = true)

last = v410
prefetch(6)

