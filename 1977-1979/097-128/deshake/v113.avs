import("..\..\common.avs")
global s8_clip = "v113"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v113 = LSMASHVideoSource(dst_dir + "v113m.mp4")
v113 = v113.ConvertToRGB32FromProps(interlaced=false)
return v113

