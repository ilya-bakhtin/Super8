import("..\..\common.avs")
global s8_clip = "v361"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v361 = LSMASHVideoSource(dst_dir + "v361m.mp4")
v361 = v361.ConvertToRGB32FromProps(interlaced=false)
return v361

