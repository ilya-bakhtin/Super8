import("..\..\common.avs")
global s8_clip = "v177"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v177 = LSMASHVideoSource(dst_dir + "v177m.mp4")
v177 = v177.ConvertToRGB32FromProps(interlaced=false)
return v177

