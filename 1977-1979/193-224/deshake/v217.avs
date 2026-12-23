import("..\..\common.avs")
global s8_clip = "v217"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v217 = LSMASHVideoSource(dst_dir + "v217m.mp4")
v217 = v217.ConvertToRGB32FromProps(interlaced=false)
return v217

