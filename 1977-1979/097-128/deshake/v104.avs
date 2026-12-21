import("..\..\common.avs")
global s8_clip = "v104"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v104 = LSMASHVideoSource(dst_dir + "v104m.mp4")
v104 = v104.ConvertToRGB32FromProps(interlaced=false)
return v104

