import("..\..\common.avs")
global s8_clip = "v174"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v174 = LSMASHVideoSource(dst_dir + "v174m.mp4")
v174 = v174.ConvertToRGB32FromProps(interlaced=false)
return v174

