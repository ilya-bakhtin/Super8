import("..\..\common.avs")
global s8_clip = "v358"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v358 = LSMASHVideoSource(dst_dir + "v358m.mp4")
v358 = v358.ConvertToRGB32FromProps(interlaced=false)
return v358

