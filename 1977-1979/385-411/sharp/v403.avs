import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v403 = LSMASHVideoSource(dst_dir + "v403rc.mp4")

v403 = v403.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v403 = v403.convertToYV12(interlaced=false)

v403 = v403.UnsharpMask(strength=500, radius=5, threshold=1)
v403 = v403.adjustBorders

va = BlankClip(v403, audio_rate = 48000, channels = 2).killVideo
v403 = v403.audioDub(va)

return v403.Prefetch

