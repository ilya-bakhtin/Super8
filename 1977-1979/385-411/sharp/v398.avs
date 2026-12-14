import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v398 = LSMASHVideoSource(dst_dir + "v398rc.mp4")

v398 = v398.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v398 = v398.convertToYV12(interlaced=false)

v398 = v398.UnsharpMask(strength=500, radius=5, threshold=1)
v398 = v398.adjustBorders

va = BlankClip(v398, audio_rate = 48000, channels = 2).killVideo
v398 = v398.audioDub(va)

return v398.Prefetch

