import("..\..\common.avs")
global s8_clip = "v227"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v227 = LSMASHVideoSource(dst_dir + "v227m.mp4")
v227 = v227.ConvertToRGB32FromProps(interlaced=false)
return v227

