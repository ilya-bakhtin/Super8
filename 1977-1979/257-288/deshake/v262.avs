import("..\..\common.avs")
global s8_clip = "v262"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v262 = LSMASHVideoSource(dst_dir + "v262m.mp4")
v262 = v262.ConvertToRGB32FromProps(interlaced=false)
return v262

