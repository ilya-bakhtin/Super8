import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v402 = LSMASHVideoSource(dst_dir + "v402rc.mp4")

v402 = v402.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v402 = v402.convertToYV12(interlaced=false)

v402 = v402.UnsharpMask(strength=500, radius=5, threshold=1)
v402 = v402.adjustBorders

va = BlankClip(v402, audio_rate = 48000, channels = 2).killVideo
v402 = v402.audioDub(va)

return v402.Prefetch

