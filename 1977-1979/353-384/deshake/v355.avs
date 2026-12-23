import("..\..\common.avs")
global s8_clip = "v355"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v355 = LSMASHVideoSource(dst_dir + "v355m.mp4")
v355 = v355.ConvertToRGB32FromProps(interlaced=false)
return v355

