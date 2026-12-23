import("..\..\common.avs")
global s8_clip = "v243"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v243 = LSMASHVideoSource(dst_dir + "v243m.mp4")
v243 = v243.ConvertToRGB32FromProps(interlaced=false)
return v243

