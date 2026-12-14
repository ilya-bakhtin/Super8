import("..\..\common.avs")
import("..\..\s8_functions.avs")
import("..\1977-1979.avs")
v401 = LSMASHVideoSource(dst_dir + "v401rc.mp4")

v401 = v401.Filter(th_SAD=900, th_SADC=900, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v401 = v401.convertToYV12(interlaced=false)

v401 = v401.UnsharpMask(strength=500, radius=5, threshold=1)
v401 = v401.adjustBorders

va = BlankClip(v401, audio_rate = 48000, channels = 2).killVideo
v401 = v401.audioDub(va)

return v401.Prefetch

