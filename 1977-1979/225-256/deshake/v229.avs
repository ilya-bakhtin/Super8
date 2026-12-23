import("..\..\common.avs")
global s8_clip = "v229"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v229 = LSMASHVideoSource(dst_dir + "v229m.mp4")
v229 = v229.ConvertToRGB32FromProps(interlaced=false)
return v229

