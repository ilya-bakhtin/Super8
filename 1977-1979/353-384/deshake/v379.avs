import("..\..\common.avs")
global s8_clip = "v379"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v379 = LSMASHVideoSource(dst_dir + "v379m.mp4")
v379 = v379.ConvertToRGB32FromProps(interlaced=false)
return v379

