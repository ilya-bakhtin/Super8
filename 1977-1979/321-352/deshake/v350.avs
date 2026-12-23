import("..\..\common.avs")
global s8_clip = "v350"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v350 = LSMASHVideoSource(dst_dir + "v350m.mp4")
v350 = v350.ConvertToRGB32FromProps(interlaced=false)
return v350

