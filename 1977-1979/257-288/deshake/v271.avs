import("..\..\common.avs")
global s8_clip = "v271"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v271 = LSMASHVideoSource(dst_dir + "v271m.mp4")
v271 = v271.ConvertToRGB32FromProps(interlaced=false)
return v271

