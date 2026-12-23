import("..\..\common.avs")
global s8_clip = "v267"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v267 = LSMASHVideoSource(dst_dir + "v267m.mp4")
v267 = v267.ConvertToRGB32FromProps(interlaced=false)
return v267

