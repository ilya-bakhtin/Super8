import("..\..\common.avs")
global s8_clip = "v223"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v223 = LSMASHVideoSource(dst_dir + "v223m.mp4")
v223 = v223.ConvertToRGB32FromProps(interlaced=false)
return v223

