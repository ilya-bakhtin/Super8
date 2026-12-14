import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v399 = LSMASHVideoSource(dst_dir + "v399rc.mp4")

v399 = v399.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v399 = v399.convertToYV12(interlaced=false)

v399 = v399.UnsharpMask(strength=500, radius=5, threshold=1)
v399 = v399.adjustBorders

va = BlankClip(v399, audio_rate = 48000, channels = 2).killVideo
v399 = v399.audioDub(va)

return v399.Prefetch

