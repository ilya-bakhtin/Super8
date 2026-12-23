import("..\..\common.avs")
global s8_clip = "v327"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v327 = LSMASHVideoSource(dst_dir + "v327m.mp4")
v327 = v327.ConvertToRGB32FromProps(interlaced=false)
return v327

