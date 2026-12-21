import("..\..\common.avs")
global s8_clip = "v66"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v66 = LSMASHVideoSource(dst_dir + "v66m.mp4")
v66 = v66.ConvertToRGB32FromProps(interlaced=false)
return v66

