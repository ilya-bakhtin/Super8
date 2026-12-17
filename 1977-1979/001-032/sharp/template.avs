import("..\..\common.avs")
import("..\..\s8_functions.avs")
global s8_clip = ""    # reads vNNNrc.mp4: no clip block of the batch master needed (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
$$$clip$$$ = LSMASHVideoSource(dst_dir + "$$$clip$$$rc.mp4")

$$$clip$$$ = $$$clip$$$.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

# stays YV24 (was convertToYV12 for warpsharp's UnsharpMask): UnsharpMaskExpr gives the same luma, chroma at full size
$$$clip$$$ = $$$clip$$$.UnsharpMaskExpr(strength=500, radius=5, threshold=1)
$$$clip$$$ = $$$clip$$$.adjustBorders
$$$clip$$$ = $$$clip$$$.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range

va = BlankClip($$$clip$$$, audio_rate = 48000, channels = 2).killVideo
$$$clip$$$ = $$$clip$$$.audioDub(va)

return $$$clip$$$.Prefetch
