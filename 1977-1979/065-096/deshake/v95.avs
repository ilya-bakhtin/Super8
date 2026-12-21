import("..\..\common.avs")
global s8_clip = "v95"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v95 = LSMASHVideoSource(dst_dir + "v95m.mp4")
v95 = v95.ConvertToRGB32FromProps(interlaced=false)
return v95

