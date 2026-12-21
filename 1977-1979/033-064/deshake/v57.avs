import("..\..\common.avs")
global s8_clip = "v57"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v57 = LSMASHVideoSource(dst_dir + "v57m.mp4")
v57 = v57.ConvertToRGB32FromProps(interlaced=false)
return v57

