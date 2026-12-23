import("..\..\common.avs")
global s8_clip = "v360"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v360 = LSMASHVideoSource(dst_dir + "v360m.mp4")
v360 = v360.ConvertToRGB32FromProps(interlaced=false)
return v360

