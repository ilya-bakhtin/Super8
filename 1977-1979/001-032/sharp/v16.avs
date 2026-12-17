import("..\..\common.avs")
import("..\..\s8_functions.avs")
global s8_clip = ""    # reads vNNNrc.mp4: no clip block of the batch master needed (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
v16 = LSMASHVideoSource(dst_dir + "v16rc.mp4")

v16 = v16.Filter(th_SAD=400, th_SADC=400, dct=1, tr=3, RefineMotion=false, contrasharp=false, blksize=16, overlap=8,\
                               truemotion=false, sigma_y=0, sigma_c=0, fft_sharp=0)

v16 = v16.convertToYV12(interlaced=false)

v16 = v16.UnsharpMask(strength=500, radius=5, threshold=1)
v16 = v16.adjustBorders

va = BlankClip(v16, audio_rate = 48000, channels = 2).killVideo
v16 = v16.audioDub(va)

return v16.Prefetch

