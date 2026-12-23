import("..\..\common.avs")
global s8_clip = "v222"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v222 = LSMASHVideoSource(dst_dir + "v222m.mp4")
v222 = v222.ConvertToRGB32FromProps(interlaced=false)
return v222

