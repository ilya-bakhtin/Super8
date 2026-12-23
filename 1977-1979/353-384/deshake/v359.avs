import("..\..\common.avs")
global s8_clip = "v359"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v359 = LSMASHVideoSource(dst_dir + "v359m.mp4")
v359 = v359.ConvertToRGB32FromProps(interlaced=false)
return v359

