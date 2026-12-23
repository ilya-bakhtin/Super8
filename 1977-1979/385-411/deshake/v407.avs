import("..\..\common.avs")
global s8_clip = "v407"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v407 = LSMASHVideoSource(dst_dir + "v407m.mp4")
v407 = v407.ConvertToRGB32FromProps(interlaced=false)
return v407

