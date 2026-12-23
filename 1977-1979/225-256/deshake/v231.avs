import("..\..\common.avs")
global s8_clip = "v231"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v231 = LSMASHVideoSource(dst_dir + "v231m.mp4")
v231 = v231.ConvertToRGB32FromProps(interlaced=false)
return v231

