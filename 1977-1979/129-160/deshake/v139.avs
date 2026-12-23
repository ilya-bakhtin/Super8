import("..\..\common.avs")
global s8_clip = "v139"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v139 = LSMASHVideoSource(dst_dir + "v139m.mp4")
v139 = v139.ConvertToRGB32FromProps(interlaced=false)
return v139

