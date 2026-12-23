import("..\..\common.avs")
global s8_clip = "v316"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v316 = LSMASHVideoSource(dst_dir + "v316m.mp4")
v316 = v316.ConvertToRGB32FromProps(interlaced=false)
return v316

