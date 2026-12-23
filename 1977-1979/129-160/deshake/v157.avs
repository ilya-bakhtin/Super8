import("..\..\common.avs")
global s8_clip = "v157"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v157 = LSMASHVideoSource(dst_dir + "v157m.mp4")
v157 = v157.ConvertToRGB32FromProps(interlaced=false)
return v157

