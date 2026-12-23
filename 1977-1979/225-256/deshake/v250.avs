import("..\..\common.avs")
global s8_clip = "v250"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v250 = LSMASHVideoSource(dst_dir + "v250m.mp4")
v250 = v250.ConvertToRGB32FromProps(interlaced=false)
return v250

