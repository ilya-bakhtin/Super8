import("..\..\common.avs")
global s8_clip = "v82"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v82 = LSMASHVideoSource(dst_dir + "v82m.mp4")
v82 = v82.ConvertToRGB32FromProps(interlaced=false)
return v82

