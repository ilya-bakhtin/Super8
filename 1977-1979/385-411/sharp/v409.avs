import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v409 = LSMASHVideoSource(dst_dir + "v409rc.mp4")

v409 = v409.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v409 = v409.convertToYV12(interlaced=false)

v409 = v409.UnsharpMask(strength=500, radius=5, threshold=1)
v409 = v409.adjustBorders

va = BlankClip(v409, audio_rate = 48000, channels = 2).killVideo
v409 = v409.audioDub(va)

return v409.Prefetch

