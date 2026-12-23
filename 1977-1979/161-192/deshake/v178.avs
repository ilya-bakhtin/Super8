import("..\..\common.avs")
global s8_clip = "v178"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v178 = LSMASHVideoSource(dst_dir + "v178m.mp4")
v178 = v178.ConvertToRGB32FromProps(interlaced=false)
return v178

