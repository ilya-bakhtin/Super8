import("..\..\common.avs")
global s8_clip = "v295"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v295 = LSMASHVideoSource(dst_dir + "v295m.mp4")
v295 = v295.ConvertToRGB32FromProps(interlaced=false)
return v295

