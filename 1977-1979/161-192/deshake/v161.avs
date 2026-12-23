import("..\..\common.avs")
global s8_clip = "v161"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v161 = LSMASHVideoSource(dst_dir + "v161m.mp4")
v161 = v161.ConvertToRGB32FromProps(interlaced=false)
return v161

