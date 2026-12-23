import("..\..\common.avs")
global s8_clip = "v169"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v169 = LSMASHVideoSource(dst_dir + "v169m.mp4")
v169 = v169.ConvertToRGB32FromProps(interlaced=false)
return v169

