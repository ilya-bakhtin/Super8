import("..\..\common.avs")
global s8_clip = "v96"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v96 = LSMASHVideoSource(dst_dir + "v96m.mp4")
v96 = v96.ConvertToRGB32FromProps(interlaced=false)
return v96

