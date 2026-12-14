import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v388 = LSMASHVideoSource(dst_dir + "v388rc.mp4")

v388 = v388.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v388 = v388.convertToYV12(interlaced=false)

v388 = v388.UnsharpMask(strength=500, radius=5, threshold=1)
v388 = v388.adjustBorders

va = BlankClip(v388, audio_rate = 48000, channels = 2).killVideo
v388 = v388.audioDub(va)

return v388.Prefetch

