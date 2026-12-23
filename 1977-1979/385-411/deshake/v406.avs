import("..\..\common.avs")
global s8_clip = "v406"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v406 = LSMASHVideoSource(dst_dir + "v406m.mp4")
v406 = v406.ConvertToRGB32FromProps(interlaced=false)
return v406

