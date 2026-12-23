import("..\..\common.avs")
global s8_clip = "v235"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v235 = LSMASHVideoSource(dst_dir + "v235m.mp4")
v235 = v235.ConvertToRGB32FromProps(interlaced=false)
return v235

