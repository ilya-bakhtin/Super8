import("..\..\common.avs")
global s8_clip = "v362"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v362 = LSMASHVideoSource(dst_dir + "v362m.mp4")
v362 = v362.ConvertToRGB32FromProps(interlaced=false)
return v362

