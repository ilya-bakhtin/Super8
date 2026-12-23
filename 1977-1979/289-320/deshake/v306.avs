import("..\..\common.avs")
global s8_clip = "v306"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v306 = LSMASHVideoSource(dst_dir + "v306m.mp4")
v306 = v306.ConvertToRGB32FromProps(interlaced=false)
return v306

