import("..\..\common.avs")
global s8_clip = "v400"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v400 = LSMASHVideoSource(dst_dir + "v400m.mp4")
v400 = v400.ConvertToRGB32FromProps(interlaced=false)
return v400

