import("..\..\common.avs")
global s8_clip = "v251"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v251 = LSMASHVideoSource(dst_dir + "v251m.mp4")
v251 = v251.ConvertToRGB32FromProps(interlaced=false)
return v251

