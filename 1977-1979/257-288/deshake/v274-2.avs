import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v274 = LSMASHVideoSource(dst_dir + "v274d.mp4").ConvertToYV24()

# the ski poles on 166-190 (user 2026-12-28, tests\2026-12-27-v274-poles): deScratchFilm hollowed out the woman's white pole, deScratchMC
# and the dust filter broke the boy's dark one. Inside these rectangles the clip keeps v274nd.mp4 (deshake\v274n-1.avs: part 1 without
# its scratch filters, same geometry) and gets no dust repair on 169-190
v274n = LSMASHVideoSource(dst_dir + "v274nd.mp4").ConvertToYV24()
v274 = v274.spotKeepRect(v274n, 166, 176, 1330, 680, 1380, 960)    # the woman's white pole
v274 = v274.spotKeepRect(v274n, 172, 172, 680, 560, 720, 700)      # the boy's dark pole
v274 = v274.spotKeepRect(v274n, 176, 178, 640, 470, 710, 800)
v274 = v274.spotKeepRect(v274n, 184, 190, 470, 660, 545, 1140)
v274p = v274
v274 = v274.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v274 = v274.spotKeepRect(v274p, 169, 176, 1330, 680, 1380, 960)
v274 = v274.spotKeepRect(v274p, 172, 172, 680, 560, 720, 700)
v274 = v274.spotKeepRect(v274p, 176, 178, 640, 470, 710, 800)
v274 = v274.spotKeepRect(v274p, 184, 190, 470, 660, 545, 1140)
v274 = v274.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v274 = v274.ConvertBits(12, fulls = true, fulld = true)

last = v274
prefetch(6)

