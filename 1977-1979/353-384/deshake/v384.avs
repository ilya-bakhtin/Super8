import("..\..\common.avs")
global s8_clip = "v384"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v384 = LSMASHVideoSource(dst_dir + "v384m.mp4")
v384 = v384.ConvertToRGB32FromProps(interlaced=false)
return v384

