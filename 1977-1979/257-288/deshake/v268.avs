import("..\..\common.avs")
global s8_clip = "v268"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v268 = LSMASHVideoSource(dst_dir + "v268m.mp4")
v268 = v268.ConvertToRGB32FromProps(interlaced=false)
return v268

