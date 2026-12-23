import("..\..\common.avs")
global s8_clip = "v370"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v370 = LSMASHVideoSource(dst_dir + "v370m.mp4")
v370 = v370.ConvertToRGB32FromProps(interlaced=false)
return v370

