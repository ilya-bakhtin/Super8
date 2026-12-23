import("..\..\common.avs")
global s8_clip = "v147"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v147 = LSMASHVideoSource(dst_dir + "v147m.mp4")
v147 = v147.ConvertToRGB32FromProps(interlaced=false)
return v147

