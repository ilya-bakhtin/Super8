import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v410 = LSMASHVideoSource(dst_dir + "v410rc.mp4")

v410 = v410.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v410 = v410.convertToYV12(interlaced=false)

v410 = v410.UnsharpMask(strength=500, radius=5, threshold=1)
v410 = v410.adjustBorders

va = BlankClip(v410, audio_rate = 48000, channels = 2).killVideo
v410 = v410.audioDub(va)

return v410.Prefetch

