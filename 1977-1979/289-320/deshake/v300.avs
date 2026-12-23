import("..\..\common.avs")
global s8_clip = "v300"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v300 = LSMASHVideoSource(dst_dir + "v300m.mp4")
v300 = v300.ConvertToRGB32FromProps(interlaced=false)
return v300

