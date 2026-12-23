import("..\..\common.avs")
global s8_clip = "v318"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v318 = LSMASHVideoSource(dst_dir + "v318m.mp4")
v318 = v318.ConvertToRGB32FromProps(interlaced=false)
return v318

