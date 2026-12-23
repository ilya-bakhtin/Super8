import("..\..\common.avs")
global s8_clip = "v323"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v323 = LSMASHVideoSource(dst_dir + "v323m.mp4")
v323 = v323.ConvertToRGB32FromProps(interlaced=false)
return v323

