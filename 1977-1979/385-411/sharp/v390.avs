import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v390 = LSMASHVideoSource(dst_dir + "v390rc.mp4")

v390 = v390.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v390 = v390.convertToYV12(interlaced=false)

v390 = v390.UnsharpMask(strength=500, radius=5, threshold=1)
v390 = v390.adjustBorders

va = BlankClip(v390, audio_rate = 48000, channels = 2).killVideo
v390 = v390.audioDub(va)

return v390.Prefetch

