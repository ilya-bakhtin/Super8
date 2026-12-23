import("..\..\common.avs")
global s8_clip = "v136"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v136 = LSMASHVideoSource(dst_dir + "v136m.mp4")
v136 = v136.ConvertToRGB32FromProps(interlaced=false)
return v136

