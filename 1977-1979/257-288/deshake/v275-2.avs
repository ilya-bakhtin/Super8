import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v275 = LSMASHVideoSource(dst_dir + "v275d.mp4").ConvertToYV24()

# v275 (user 2026-12-28: the 2025 render is better, "V3", tests\2026-12-27-v275-old\variants): no dust filter (it patched the bright
# flicker frames, ENHANCEMENTS.md item 5a) and thSAD 900 as in 2025; part 1 from the scan without deblockJpeg (master)
#v275 = v275.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v275 = v275.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v275 = v275.ConvertBits(12, fulls = true, fulld = true)

last = v275
prefetch(6)

