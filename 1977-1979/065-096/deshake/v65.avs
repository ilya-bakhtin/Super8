import("..\..\common.avs")
global s8_clip = "v65"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v65 = LSMASHVideoSource(dst_dir + "v65m.mp4")
v65 = v65.ConvertToRGB32FromProps(interlaced=false)
return v65

