import("..\..\common.avs")
global s8_clip = "v13"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v13 = LSMASHVideoSource(dst_dir + "v13m.mp4")
v13 = v13.ConvertToRGB32FromProps(interlaced=false)
return v13

