import("..\..\common.avs")
global s8_clip = "v111"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v111 = LSMASHVideoSource(dst_dir + "v111m.mp4")
v111 = v111.ConvertToRGB32FromProps(interlaced=false)
return v111

