import("..\..\common.avs")
global s8_clip = "v410"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v410 = LSMASHVideoSource(dst_dir + "v410m.mp4")
v410 = v410.ConvertToRGB32FromProps(interlaced=false)
return v410

