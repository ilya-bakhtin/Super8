import("..\..\common.avs")
global s8_clip = "v199"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v199 = LSMASHVideoSource(dst_dir + "v199m.mp4")
v199 = v199.ConvertToRGB32FromProps(interlaced=false)
return v199

