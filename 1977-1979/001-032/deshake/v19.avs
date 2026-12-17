import("..\..\common.avs")
global s8_clip = "v19"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v19 = LSMASHVideoSource(dst_dir + "v19m.mp4")
v19 = v19.ConvertToRGB32FromProps(interlaced=false)
return v19

