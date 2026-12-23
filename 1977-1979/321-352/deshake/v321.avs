import("..\..\common.avs")
global s8_clip = "v321"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v321 = LSMASHVideoSource(dst_dir + "v321m.mp4")
v321 = v321.ConvertToRGB32FromProps(interlaced=false)
return v321

