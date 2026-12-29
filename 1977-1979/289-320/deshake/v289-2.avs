import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v289 = LSMASHVideoSource(dst_dir + "v289d.mp4").ConvertToYV24()

v289d = v289
v289w = v289.spotRemoveMC(wide = 48)     # the boy's hand on frame 105 (user 2026-12-27): wider add-back, which keeps it;
                                         # on the whole clip it would also keep dirt blobs (tests\2026-12-27-v172-flowers)
v289 = v289.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v289 = v289.Trim(0, 104) + v289w.Trim(105, -1) + v289.Trim(106, 0)     # frame 105 from the wider add-back
# the boy's shoulder on frame 105 keeps the d inside this rectangle (JOB 29 A, 2026-12-29, tests\2026-12-29-v289-speck): the arm
# swings fast there, the compensated neighbours don't match, so the filter took its light edge for bright specks and filled them
# with dark arm / shadow pixels (dark blobs with light rims, with and without wide = 48)
v289 = v289.spotKeepRect(v289d, 105, 105, 790, 800, 860, 930)
v289 = v289.spotKeepRect(v289d, 105, 105, 860, 975, 910, 1105)     # the same on the light notch and block of the arm / hand below it (JOB 29 A2)
v289 = v289.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v289 = v289.ConvertBits(12, fulls = true, fulld = true)

last = v289
prefetch(6)

