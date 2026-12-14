import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v385 = LSMASHVideoSource(dst_dir + "v385rc.mp4")

v385 = v385.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v385 = v385.convertToYV12(interlaced=false)

v385 = v385.UnsharpMask(strength=500, radius=5, threshold=1)
v385 = v385.adjustBorders

va = BlankClip(v385, audio_rate = 48000, channels = 2).killVideo
v385 = v385.audioDub(va)

return v385.Prefetch

