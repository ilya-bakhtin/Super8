import("..\..\common.avs")
global s8_clip = "v343"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v343 = LSMASHVideoSource(dst_dir + "v343m.mp4")
v343 = v343.ConvertToRGB32FromProps(interlaced=false)
return v343

