import("..\..\common.avs")
global s8_clip = "v339"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v339 = LSMASHVideoSource(dst_dir + "v339m.mp4")
v339 = v339.ConvertToRGB32FromProps(interlaced=false)
return v339

