import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v411 = LSMASHVideoSource(dst_dir + "v411d.mp4").ConvertToYV24()

# v411 (user 2026-12-29: as close to 2025 as possible, "V3" as v372): no dust filter and thSAD 900 as in 2025; part 1 from the
# scan without deblockJpeg (master)
#v411 = v411.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v411 = v411.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v411 = v411.ConvertBits(12, fulls = true, fulld = true)

last = v411
prefetch(6)

