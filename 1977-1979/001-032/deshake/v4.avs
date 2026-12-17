import("..\..\common.avs")
global s8_clip = "v4"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v4 = LSMASHVideoSource(dst_dir + "v4m.mp4")
v4 = v4.ConvertToRGB32FromProps(interlaced=false)
return v4

