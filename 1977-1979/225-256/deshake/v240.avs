import("..\..\common.avs")
global s8_clip = "v240"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v240 = LSMASHVideoSource(dst_dir + "v240m.mp4")
v240 = v240.ConvertToRGB32FromProps(interlaced=false)
return v240

