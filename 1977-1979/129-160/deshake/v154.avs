import("..\..\common.avs")
global s8_clip = "v154"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v154 = LSMASHVideoSource(dst_dir + "v154m.mp4")
v154 = v154.ConvertToRGB32FromProps(interlaced=false)
return v154

