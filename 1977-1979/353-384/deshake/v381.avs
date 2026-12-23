import("..\..\common.avs")
global s8_clip = "v381"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v381 = LSMASHVideoSource(dst_dir + "v381m.mp4")
v381 = v381.ConvertToRGB32FromProps(interlaced=false)
return v381

