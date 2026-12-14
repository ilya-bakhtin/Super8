import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v396 = LSMASHVideoSource(dst_dir + "v396rc.mp4")

v396 = v396.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v396 = v396.convertToYV12(interlaced=false)

v396 = v396.UnsharpMask(strength=500, radius=5, threshold=1)
v396 = v396.adjustBorders

va = BlankClip(v396, audio_rate = 48000, channels = 2).killVideo
v396 = v396.audioDub(va)

return v396.Prefetch

