import("..\..\common.avs")
global s8_clip = "v389"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v389 = LSMASHVideoSource(dst_dir + "v389m.mp4")
v389 = v389.ConvertToRGB32FromProps(interlaced=false)
return v389

