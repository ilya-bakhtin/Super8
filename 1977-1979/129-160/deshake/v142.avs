import("..\..\common.avs")
global s8_clip = "v142"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v142 = LSMASHVideoSource(dst_dir + "v142m.mp4")
v142 = v142.ConvertToRGB32FromProps(interlaced=false)
return v142

