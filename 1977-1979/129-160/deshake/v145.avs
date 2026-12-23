import("..\..\common.avs")
global s8_clip = "v145"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v145 = LSMASHVideoSource(dst_dir + "v145m.mp4")
v145 = v145.ConvertToRGB32FromProps(interlaced=false)
return v145

