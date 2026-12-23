import("..\..\common.avs")
global s8_clip = "v284"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v284 = LSMASHVideoSource(dst_dir + "v284m.mp4")
v284 = v284.ConvertToRGB32FromProps(interlaced=false)
return v284

