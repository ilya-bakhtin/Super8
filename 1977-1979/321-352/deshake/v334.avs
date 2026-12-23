import("..\..\common.avs")
global s8_clip = "v334"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v334 = LSMASHVideoSource(dst_dir + "v334m.mp4")
v334 = v334.ConvertToRGB32FromProps(interlaced=false)
return v334

