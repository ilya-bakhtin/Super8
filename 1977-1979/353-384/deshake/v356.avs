import("..\..\common.avs")
global s8_clip = "v356"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v356 = LSMASHVideoSource(dst_dir + "v356m.mp4")
v356 = v356.ConvertToRGB32FromProps(interlaced=false)
return v356

