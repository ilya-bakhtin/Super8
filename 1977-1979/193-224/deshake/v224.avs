import("..\..\common.avs")
global s8_clip = "v224"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v224 = LSMASHVideoSource(dst_dir + "v224m.mp4")
v224 = v224.ConvertToRGB32FromProps(interlaced=false)
return v224

