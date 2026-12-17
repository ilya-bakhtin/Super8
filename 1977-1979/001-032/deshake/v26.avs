import("..\..\common.avs")
global s8_clip = "v26"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v26 = LSMASHVideoSource(dst_dir + "v26m.mp4")
v26 = v26.ConvertToRGB32FromProps(interlaced=false)
return v26

