import("..\..\common.avs")
global s8_clip = "v191"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v191 = LSMASHVideoSource(dst_dir + "v191m.mp4")
v191 = v191.ConvertToRGB32FromProps(interlaced=false)
return v191

