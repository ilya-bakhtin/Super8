import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v397 = LSMASHVideoSource(dst_dir + "v397rc.mp4")

v397 = v397.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v397 = v397.convertToYV12(interlaced=false)

v397 = v397.UnsharpMask(strength=500, radius=5, threshold=1)
v397 = v397.adjustBorders

va = BlankClip(v397, audio_rate = 48000, channels = 2).killVideo
v397 = v397.audioDub(va)

return v397.Prefetch

