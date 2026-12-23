import("..\..\common.avs")
global s8_clip = "v344"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v344 = LSMASHVideoSource(dst_dir + "v344m.mp4")
v344 = v344.ConvertToRGB32FromProps(interlaced=false)
return v344

