import("..\..\common.avs")
global s8_clip = "v375"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v375 = LSMASHVideoSource(dst_dir + "v375m.mp4")
v375 = v375.ConvertToRGB32FromProps(interlaced=false)
return v375

