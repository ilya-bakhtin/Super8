import("..\..\common.avs")
global s8_clip = "v7"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v7 = LSMASHVideoSource(dst_dir + "v7m.mp4")
v7 = v7.ConvertToRGB32FromProps(interlaced=false)
return v7

