import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v404 = LSMASHVideoSource(dst_dir + "v404rc.mp4")

v404 = v404.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v404 = v404.convertToYV12(interlaced=false)

v404 = v404.UnsharpMask(strength=500, radius=5, threshold=1)
v404 = v404.adjustBorders

va = BlankClip(v404, audio_rate = 48000, channels = 2).killVideo
v404 = v404.audioDub(va)

return v404.Prefetch

