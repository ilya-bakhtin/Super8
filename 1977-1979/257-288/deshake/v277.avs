import("..\..\common.avs")
global s8_clip = "v277"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v277 = LSMASHVideoSource(dst_dir + "v277m.mp4")
v277 = v277.ConvertToRGB32FromProps(interlaced=false)
return v277

