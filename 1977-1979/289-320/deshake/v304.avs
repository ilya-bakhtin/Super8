import("..\..\common.avs")
global s8_clip = "v304"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v304 = LSMASHVideoSource(dst_dir + "v304m.mp4")
v304 = v304.ConvertToRGB32FromProps(interlaced=false)
return v304

