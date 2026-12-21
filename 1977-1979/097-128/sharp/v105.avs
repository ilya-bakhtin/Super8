import("..\..\common.avs")
import("..\..\s8_functions.avs")
global s8_clip = ""    # reads vNNNrc.mp4: no clip block of the batch master needed (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
v105 = LSMASHVideoSource(dst_dir + "v105rc.mp4")

v105 = v105.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

# stays YV24 (was convertToYV12 for warpsharp's UnsharpMask). UnsharpMaskPre ("pre500", s8_functions): UnsharpMaskExpr (same luma
# as warpsharp's UnsharpMask, chroma at full size) on a 3x3-blurred copy, added back as detail: less grain amplification
v105 = v105.UnsharpMaskPre(strength=500, radius=5, threshold=1)
v105 = v105.adjustBorders
v105 = v105.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range

return v105.Prefetch

