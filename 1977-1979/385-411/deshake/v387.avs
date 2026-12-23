import("..\..\common.avs")
global s8_clip = "v387"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v387 = LSMASHVideoSource(dst_dir + "v387m.mp4")
v387 = v387.ConvertToRGB32FromProps(interlaced=false)
return v387

