import("..\..\common.avs")
global s8_clip = "v43"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v43 = LSMASHVideoSource(dst_dir + "v43m.mp4")
v43 = v43.ConvertToRGB32FromProps(interlaced=false)
return v43

