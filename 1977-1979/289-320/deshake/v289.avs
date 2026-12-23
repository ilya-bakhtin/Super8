import("..\..\common.avs")
global s8_clip = "v289"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v289 = LSMASHVideoSource(dst_dir + "v289m.mp4")
v289 = v289.ConvertToRGB32FromProps(interlaced=false)
return v289

