import("..\..\common.avs")
global s8_clip = "v121"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v121 = LSMASHVideoSource(dst_dir + "v121m.mp4")
v121 = v121.ConvertToRGB32FromProps(interlaced=false)
return v121

