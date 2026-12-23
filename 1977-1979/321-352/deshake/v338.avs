import("..\..\common.avs")
global s8_clip = "v338"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v338 = LSMASHVideoSource(dst_dir + "v338m.mp4")
v338 = v338.ConvertToRGB32FromProps(interlaced=false)
return v338

