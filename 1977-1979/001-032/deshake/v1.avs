import("..\..\common.avs")
global s8_clip = "v1"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v1 = LSMASHVideoSource(dst_dir + "v1m.mp4")
v1 = v1.ConvertToRGB32FromProps(interlaced=false)
return v1

