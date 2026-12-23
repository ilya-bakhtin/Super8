import("..\..\common.avs")
global s8_clip = "v152"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v152 = LSMASHVideoSource(dst_dir + "v152m.mp4")
v152 = v152.ConvertToRGB32FromProps(interlaced=false)
return v152

