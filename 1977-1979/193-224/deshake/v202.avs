import("..\..\common.avs")
global s8_clip = "v202"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v202 = LSMASHVideoSource(dst_dir + "v202m.mp4")
v202 = v202.ConvertToRGB32FromProps(interlaced=false)
return v202

