import("..\..\common.avs")
global s8_clip = "v119"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v119 = LSMASHVideoSource(dst_dir + "v119m.mp4")
v119 = v119.ConvertToRGB32FromProps(interlaced=false)
return v119

