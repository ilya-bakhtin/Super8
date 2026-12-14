import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v407 = LSMASHVideoSource(dst_dir + "v407rc.mp4")

v407 = v407.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v407 = v407.convertToYV12(interlaced=false)

v407 = v407.UnsharpMask(strength=500, radius=5, threshold=1)
v407 = v407.adjustBorders

va = BlankClip(v407, audio_rate = 48000, channels = 2).killVideo
v407 = v407.audioDub(va)

return v407.Prefetch

