import("..\..\common.avs")
global s8_clip = "v357"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v357 = LSMASHVideoSource(dst_dir + "v357m.mp4")
v357 = v357.ConvertToRGB32FromProps(interlaced=false)
return v357

