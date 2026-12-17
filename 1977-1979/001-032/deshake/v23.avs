import("..\..\common.avs")
global s8_clip = "v23"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v23 = LSMASHVideoSource(dst_dir + "v23m.mp4")
v23 = v23.ConvertToRGB32FromProps(interlaced=false)
return v23

