import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v263 = LSMASHVideoSource(dst_dir + "v263d.mp4").ConvertToYV24()

v263d = v263
v263 = v263.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v263 = v263.Trim(0, 63) + v263d.Trim(64, -1) + v263.Trim(65, 0)     # frame 64 without the dust filter (user 2026-12-27): a bright frame
                                                                    # in a fast pan over snow; the filter replaced 18 % of it with the darker
                                                                    # neighbours (tests\2026-12-27-flicker-patch)
v263 = v263.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v263 = v263.ConvertBits(12, fulls = true, fulld = true)

last = v263
prefetch(6)

