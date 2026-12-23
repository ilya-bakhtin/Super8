import("..\..\common.avs")
global s8_clip = "v218"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v218 = LSMASHVideoSource(dst_dir + "v218m.mp4")
v218 = v218.ConvertToRGB32FromProps(interlaced=false)
return v218

