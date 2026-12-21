import("..\..\common.avs")
global s8_clip = "v128"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v128 = LSMASHVideoSource(dst_dir + "v128m.mp4")
v128 = v128.ConvertToRGB32FromProps(interlaced=false)
return v128

