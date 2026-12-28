import("..\..\common.avs")
import("..\..\s8_functions.avs")
global s8_clip = ""    # reads vNNNrc.mp4: no clip block of the batch master needed (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
v275 = LSMASHVideoSource(dst_dir + "v275rc.mp4")

v275 = v275.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

# v275 (user 2026-12-28: the 2025 render is better, "V3", tests\2026-12-27-v275-old\variants): thSAD 900 and the plain USM 500 of 2025;
# UnsharpMaskExpr gives warpsharp's luma, chroma at full size (stays YV24)
v275 = v275.UnsharpMaskExpr(strength=500, radius=5, threshold=1)
v275 = v275.adjustBorders
v275 = v275.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range

return v275.Prefetch

