import("..\..\common.avs")
import("..\..\s8_functions.avs")
global s8_clip = ""    # reads vNNNrc.mp4: no clip block of the batch master needed (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
v235 = LSMASHVideoSource(dst_dir + "v235rc.mp4")

v235 = v235.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

# stays YV24 (was convertToYV12 for warpsharp's UnsharpMask). UnsharpMaskPreF (s8_functions, 2026-12-23): "pre500" (USM 500 / 5
# of a 3x3-blurred copy, added back as detail) in float without threshold: no specks on smooth areas
v235 = v235.UnsharpMaskPreF(strength=500, radius=5)
v235 = v235.adjustBorders
v235 = v235.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range

return v235.Prefetch

