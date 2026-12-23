import("..\..\common.avs")
global s8_clip = "v151"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v151 = LSMASHVideoSource(dst_dir + "v151m.mp4")
v151 = v151.ConvertToRGB32FromProps(interlaced=false)
return v151

