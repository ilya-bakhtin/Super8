import("..\..\common.avs")
global s8_clip = "v206"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v206 = LSMASHVideoSource(dst_dir + "v206m.mp4")
v206 = v206.ConvertToRGB32FromProps(interlaced=false)
return v206

