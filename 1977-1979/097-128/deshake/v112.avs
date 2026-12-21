import("..\..\common.avs")
global s8_clip = "v112"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v112 = LSMASHVideoSource(dst_dir + "v112m.mp4")
v112 = v112.ConvertToRGB32FromProps(interlaced=false)
return v112

