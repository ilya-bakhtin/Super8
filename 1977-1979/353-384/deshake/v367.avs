import("..\..\common.avs")
global s8_clip = "v367"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v367 = LSMASHVideoSource(dst_dir + "v367m.mp4")
v367 = v367.ConvertToRGB32FromProps(interlaced=false)
return v367

