import("..\..\common.avs")
global s8_clip = "v135"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v135 = LSMASHVideoSource(dst_dir + "v135m.mp4")
v135 = v135.ConvertToRGB32FromProps(interlaced=false)
return v135

