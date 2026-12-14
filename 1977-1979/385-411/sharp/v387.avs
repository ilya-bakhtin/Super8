import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v387 = LSMASHVideoSource(dst_dir + "v387rc.mp4")

v387 = v387.Filter(th_SAD=300, th_SADC=300, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v387 = v387.convertToYV12(interlaced=false)

v387 = v387.UnsharpMask(strength=500, radius=5, threshold=1)
v387 = v387.adjustBorders

va = BlankClip(v387, audio_rate = 48000, channels = 2).killVideo
v387 = v387.audioDub(va)

return v387.Prefetch

