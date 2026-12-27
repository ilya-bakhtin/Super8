import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v289 = LSMASHVideoSource(dst_dir + "v289d.mp4").ConvertToYV24()

v289w = v289.spotRemoveMC(wide = 48)     # the boy's hand on frame 105 (user 2026-12-27): wider add-back, which keeps it;
                                         # on the whole clip it would also keep dirt blobs (tests\2026-12-27-v172-flowers)
v289 = v289.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v289 = v289.Trim(0, 104) + v289w.Trim(105, -1) + v289.Trim(106, 0)     # frame 105 from the wider add-back
v289 = v289.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v289 = v289.ConvertBits(12, fulls = true, fulld = true)

last = v289
prefetch(6)

