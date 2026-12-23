import("..\..\common.avs")
global s8_clip = "v368"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v368 = LSMASHVideoSource(dst_dir + "v368m.mp4")
v368 = v368.ConvertToRGB32FromProps(interlaced=false)
return v368

