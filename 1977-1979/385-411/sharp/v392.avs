import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v392 = LSMASHVideoSource(dst_dir + "v392rc.mp4")

v392 = v392.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v392 = v392.convertToYV12(interlaced=false)

v392 = v392.UnsharpMask(strength=500, radius=5, threshold=1)
v392 = v392.adjustBorders

va = BlankClip(v392, audio_rate = 48000, channels = 2).killVideo
v392 = v392.audioDub(va)

return v392.Prefetch

