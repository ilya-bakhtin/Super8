import("..\..\common.avs")
global s8_clip = "v77"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v77 = LSMASHVideoSource(dst_dir + "v77m.mp4")
v77 = v77.ConvertToRGB32FromProps(interlaced=false)
return v77

