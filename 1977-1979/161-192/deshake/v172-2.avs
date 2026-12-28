import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v172 = LSMASHVideoSource(dst_dir + "v172d.mp4").ConvertToYV24()

v172 = v172.spotRemoveMC(chroma = true, bguard = 6, bgk = 0.5, bgo = 12, bgseed = 3, bgmc = true, bgb = 2, bgdk = 3)
# dust and hair on the stabilised clip (spots.avs); chroma = true (colour film): the replaced pixels also get the compensated
# neighbours' U, V. Bright-object guard gM (user 2026-12-28, tests\2026-12-27-v172-flowers and tests\2026-12-28-guard): white flowers
# that flicker between frames are given back when the neighbours show them within 6 px
v172 = v172.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2, out16=true)
# 12-bit lossless f (2026-12-23): SMDegrain's 16-bit result is kept for the colour stage, which works in float (s8_functions)
v172 = v172.ConvertBits(12, fulls = true, fulld = true)

last = v172
prefetch(6)

