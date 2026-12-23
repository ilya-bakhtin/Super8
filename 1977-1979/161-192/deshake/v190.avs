import("..\..\common.avs")
global s8_clip = "v190"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v190 = LSMASHVideoSource(dst_dir + "v190m.mp4")
v190 = v190.ConvertToRGB32FromProps(interlaced=false)
return v190

