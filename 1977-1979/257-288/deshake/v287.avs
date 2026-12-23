import("..\..\common.avs")
global s8_clip = "v287"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v287 = LSMASHVideoSource(dst_dir + "v287m.mp4")
v287 = v287.ConvertToRGB32FromProps(interlaced=false)
return v287

