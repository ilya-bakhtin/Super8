import("..\..\common.avs")
global s8_clip = "v3"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v3 = LSMASHVideoSource(dst_dir + "v3m.mp4")
v3 = v3.ConvertToRGB32FromProps(interlaced=false)
return v3

