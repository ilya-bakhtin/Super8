import("..\..\common.avs")
global s8_clip = "v120"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v120 = LSMASHVideoSource(dst_dir + "v120m.mp4")
v120 = v120.ConvertToRGB32FromProps(interlaced=false)
return v120

