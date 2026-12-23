import("..\..\common.avs")
global s8_clip = "v276"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v276 = LSMASHVideoSource(dst_dir + "v276m.mp4")
v276 = v276.ConvertToRGB32FromProps(interlaced=false)
return v276

