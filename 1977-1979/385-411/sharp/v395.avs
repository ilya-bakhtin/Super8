import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v395 = LSMASHVideoSource(dst_dir + "v395rc.mp4")

v395 = v395.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v395 = v395.convertToYV12(interlaced=false)

v395 = v395.UnsharpMask(strength=500, radius=5, threshold=1)
v395 = v395.adjustBorders

va = BlankClip(v395, audio_rate = 48000, channels = 2).killVideo
v395 = v395.audioDub(va)

return v395.Prefetch

