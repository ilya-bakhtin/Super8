import("..\..\common.avs")
global s8_clip = "v311"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v311 = LSMASHVideoSource(dst_dir + "v311m.mp4")
v311 = v311.ConvertToRGB32FromProps(interlaced=false)
return v311

