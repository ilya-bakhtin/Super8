import("..\..\common.avs")
global s8_clip = "v138"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v138 = LSMASHVideoSource(dst_dir + "v138m.mp4")
v138 = v138.ConvertToRGB32FromProps(interlaced=false)
return v138

