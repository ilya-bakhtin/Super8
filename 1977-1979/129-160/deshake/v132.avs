import("..\..\common.avs")
global s8_clip = "v132"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v132 = LSMASHVideoSource(dst_dir + "v132m.mp4")
v132 = v132.ConvertToRGB32FromProps(interlaced=false)
return v132

