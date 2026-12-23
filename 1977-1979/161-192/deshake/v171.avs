import("..\..\common.avs")
global s8_clip = "v171"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v171 = LSMASHVideoSource(dst_dir + "v171m.mp4")
v171 = v171.ConvertToRGB32FromProps(interlaced=false)
return v171

