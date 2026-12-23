import("..\..\common.avs")
global s8_clip = "v290"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v290 = LSMASHVideoSource(dst_dir + "v290m.mp4")
v290 = v290.ConvertToRGB32FromProps(interlaced=false)
return v290

