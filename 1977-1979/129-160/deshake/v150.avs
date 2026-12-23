import("..\..\common.avs")
global s8_clip = "v150"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v150 = LSMASHVideoSource(dst_dir + "v150m.mp4")
v150 = v150.ConvertToRGB32FromProps(interlaced=false)
return v150

