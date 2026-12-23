import("..\..\common.avs")
global s8_clip = "v225"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v225 = LSMASHVideoSource(dst_dir + "v225m.mp4")
v225 = v225.ConvertToRGB32FromProps(interlaced=false)
return v225

