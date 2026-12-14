import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v389 = LSMASHVideoSource(dst_dir + "v389rc.mp4")

v389 = v389.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v389 = v389.convertToYV12(interlaced=false)

v389 = v389.UnsharpMask(strength=500, radius=5, threshold=1)
v389 = v389.adjustBorders

va = BlankClip(v389, audio_rate = 48000, channels = 2).killVideo
v389 = v389.audioDub(va)

return v389.Prefetch

