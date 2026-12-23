import("..\..\common.avs")
global s8_clip = "v301"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v301 = LSMASHVideoSource(dst_dir + "v301m.mp4")
v301 = v301.ConvertToRGB32FromProps(interlaced=false)
return v301

