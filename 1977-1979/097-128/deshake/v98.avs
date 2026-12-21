import("..\..\common.avs")
global s8_clip = "v98"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v98 = LSMASHVideoSource(dst_dir + "v98m.mp4")
v98 = v98.ConvertToRGB32FromProps(interlaced=false)
return v98

