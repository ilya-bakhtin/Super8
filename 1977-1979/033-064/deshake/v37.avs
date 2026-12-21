import("..\..\common.avs")
global s8_clip = "v37"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v37 = LSMASHVideoSource(dst_dir + "v37m.mp4")
v37 = v37.ConvertToRGB32FromProps(interlaced=false)
return v37

