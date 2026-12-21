import("..\..\common.avs")
global s8_clip = "v116"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v116 = LSMASHVideoSource(dst_dir + "v116m.mp4")
v116 = v116.ConvertToRGB32FromProps(interlaced=false)
return v116

