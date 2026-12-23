import("..\..\common.avs")
global s8_clip = "v168"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v168 = LSMASHVideoSource(dst_dir + "v168m.mp4")
v168 = v168.ConvertToRGB32FromProps(interlaced=false)
return v168

