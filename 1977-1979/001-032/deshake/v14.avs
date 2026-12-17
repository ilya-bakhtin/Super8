import("..\..\common.avs")
global s8_clip = "v14"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v14 = LSMASHVideoSource(dst_dir + "v14m.mp4")
v14 = v14.ConvertToRGB32FromProps(interlaced=false)
return v14

