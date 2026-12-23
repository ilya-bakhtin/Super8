import("..\..\common.avs")
global s8_clip = "v397"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v397 = LSMASHVideoSource(dst_dir + "v397m.mp4")
v397 = v397.ConvertToRGB32FromProps(interlaced=false)
return v397

