import("..\..\common.avs")
global s8_clip = "v382"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v382 = LSMASHVideoSource(dst_dir + "v382m.mp4")
v382 = v382.ConvertToRGB32FromProps(interlaced=false)
return v382

