import("..\..\common.avs")
global s8_clip = "v108"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v108 = LSMASHVideoSource(dst_dir + "v108m.mp4")
v108 = v108.ConvertToRGB32FromProps(interlaced=false)
return v108

