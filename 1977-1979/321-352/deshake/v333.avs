import("..\..\common.avs")
global s8_clip = "v333"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v333 = LSMASHVideoSource(dst_dir + "v333m.mp4")
v333 = v333.ConvertToRGB32FromProps(interlaced=false)
return v333

