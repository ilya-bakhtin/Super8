import("..\..\common.avs")
global s8_clip = "v44"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v44 = LSMASHVideoSource(dst_dir + "v44m.mp4")
v44 = v44.ConvertToRGB32FromProps(interlaced=false)
return v44

