import("..\..\common.avs")
global s8_clip = "v331"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v331 = LSMASHVideoSource(dst_dir + "v331m.mp4")
v331 = v331.ConvertToRGB32FromProps(interlaced=false)
return v331

