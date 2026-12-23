import("..\..\common.avs")
global s8_clip = "v194"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v194 = LSMASHVideoSource(dst_dir + "v194m.mp4")
v194 = v194.ConvertToRGB32FromProps(interlaced=false)
return v194

