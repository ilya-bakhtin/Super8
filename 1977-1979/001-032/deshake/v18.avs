import("..\..\common.avs")
global s8_clip = "v18"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v18 = LSMASHVideoSource(dst_dir + "v18m.mp4")
v18 = v18.ConvertToRGB32FromProps(interlaced=false)
return v18

