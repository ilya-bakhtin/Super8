import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v406 = LSMASHVideoSource(dst_dir + "v406rc.mp4")

v406 = v406.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v406 = v406.convertToYV12(interlaced=false)

v406 = v406.UnsharpMask(strength=500, radius=5, threshold=1)
v406 = v406.adjustBorders

va = BlankClip(v406, audio_rate = 48000, channels = 2).killVideo
v406 = v406.audioDub(va)

return v406.Prefetch

