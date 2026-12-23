import("..\..\common.avs")
global s8_clip = "v131"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v131 = LSMASHVideoSource(dst_dir + "v131m.mp4")
v131 = v131.ConvertToRGB32FromProps(interlaced=false)
return v131

