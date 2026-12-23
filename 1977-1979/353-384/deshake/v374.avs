import("..\..\common.avs")
global s8_clip = "v374"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v374 = LSMASHVideoSource(dst_dir + "v374m.mp4")
v374 = v374.ConvertToRGB32FromProps(interlaced=false)
return v374

