import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v317 = LSMASHVideoSource(dst_dir + "v317d.mp4").ConvertToYV24()

v317 = v317.spotRemoveMC(fsharp = 0)     # dust and hair on the stabilised clip (spots.avs); fsharp = 0: the findability
                                         # test also for sharp detections, keeps the woman's face on frame 3 (user
                                         # 2026-12-27; clean on the whole clip, tests\2026-12-27-v172-flowers)
v317 = v317.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v317 = v317.ConvertBits(12, fulls = true, fulld = true)

last = v317
prefetch(6)

