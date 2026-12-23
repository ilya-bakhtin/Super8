import("..\..\common.avs")
global s8_clip = "v134"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v134 = LSMASHVideoSource(dst_dir + "v134m.mp4")
v134 = v134.ConvertToRGB32FromProps(interlaced=false)
return v134

