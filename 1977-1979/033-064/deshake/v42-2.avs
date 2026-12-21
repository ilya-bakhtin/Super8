import("..\..\s8_functions.avs")
import("..\..\spots.avs")
import("..\..\common.avs")

# pass 2, part 2: the deshaked clip of vNNN-1.avs (lossless); the batch master is not needed here
v42 = LSMASHVideoSource(dst_dir + "v42d.mp4").ConvertToYV24()

v42 = v42.spotRemoveMC()     # dust and hair on the stabilised clip (spots.avs)
v42 = v42.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, prefilter=2)

last = v42
prefetch(6)

