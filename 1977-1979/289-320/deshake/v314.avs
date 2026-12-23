import("..\..\common.avs")
global s8_clip = "v314"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v314 = LSMASHVideoSource(dst_dir + "v314m.mp4")
v314 = v314.ConvertToRGB32FromProps(interlaced=false)
return v314

