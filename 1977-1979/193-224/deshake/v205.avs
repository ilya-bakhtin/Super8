import("..\..\common.avs")
global s8_clip = "v205"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v205 = LSMASHVideoSource(dst_dir + "v205m.mp4")
v205 = v205.ConvertToRGB32FromProps(interlaced=false)
return v205

