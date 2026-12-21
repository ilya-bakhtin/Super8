import("..\..\common.avs")
global s8_clip = "v87"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v87 = LSMASHVideoSource(dst_dir + "v87m.mp4")
v87 = v87.ConvertToRGB32FromProps(interlaced=false)
return v87

