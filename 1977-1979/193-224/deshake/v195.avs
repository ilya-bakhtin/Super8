import("..\..\common.avs")
global s8_clip = "v195"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v195 = LSMASHVideoSource(dst_dir + "v195m.mp4")
v195 = v195.ConvertToRGB32FromProps(interlaced=false)
return v195

