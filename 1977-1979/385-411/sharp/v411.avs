import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v411 = LSMASHVideoSource(dst_dir + "v411rc.mp4")

v411 = v411.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v411 = v411.convertToYV12(interlaced=false)

v411 = v411.UnsharpMask(strength=500, radius=5, threshold=1)
v411 = v411.adjustBorders

va = BlankClip(v411, audio_rate = 48000, channels = 2).killVideo
v411 = v411.audioDub(va)

return v411.Prefetch

