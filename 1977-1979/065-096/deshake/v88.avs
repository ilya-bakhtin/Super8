import("..\..\common.avs")
global s8_clip = "v88"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v88 = LSMASHVideoSource(dst_dir + "v88m.mp4")
v88 = v88.ConvertToRGB32FromProps(interlaced=false)
return v88

