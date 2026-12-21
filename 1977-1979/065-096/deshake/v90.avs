import("..\..\common.avs")
global s8_clip = "v90"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v90 = LSMASHVideoSource(dst_dir + "v90m.mp4")
v90 = v90.ConvertToRGB32FromProps(interlaced=false)
return v90

