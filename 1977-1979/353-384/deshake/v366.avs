import("..\..\common.avs")
global s8_clip = "v366"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v366 = LSMASHVideoSource(dst_dir + "v366m.mp4")
v366 = v366.ConvertToRGB32FromProps(interlaced=false)
return v366

