import("..\..\common.avs")
global s8_clip = "v388"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v388 = LSMASHVideoSource(dst_dir + "v388m.mp4")
v388 = v388.ConvertToRGB32FromProps(interlaced=false)
return v388

