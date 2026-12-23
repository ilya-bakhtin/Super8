import("..\..\common.avs")
global s8_clip = "v298"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v298 = LSMASHVideoSource(dst_dir + "v298m.mp4")
v298 = v298.ConvertToRGB32FromProps(interlaced=false)
return v298

