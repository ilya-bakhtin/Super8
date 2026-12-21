import("..\..\common.avs")
global s8_clip = "v107"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v107 = LSMASHVideoSource(dst_dir + "v107m.mp4")
v107 = v107.ConvertToRGB32FromProps(interlaced=false)
return v107

