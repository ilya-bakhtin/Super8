import("..\..\common.avs")
global s8_clip = "v255"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v255 = LSMASHVideoSource(dst_dir + "v255m.mp4")
v255 = v255.ConvertToRGB32FromProps(interlaced=false)
return v255

