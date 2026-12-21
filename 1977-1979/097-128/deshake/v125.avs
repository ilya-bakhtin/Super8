import("..\..\common.avs")
global s8_clip = "v125"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v125 = LSMASHVideoSource(dst_dir + "v125m.mp4")
v125 = v125.ConvertToRGB32FromProps(interlaced=false)
return v125

