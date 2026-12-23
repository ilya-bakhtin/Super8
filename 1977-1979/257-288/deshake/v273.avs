import("..\..\common.avs")
global s8_clip = "v273"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v273 = LSMASHVideoSource(dst_dir + "v273m.mp4")
v273 = v273.ConvertToRGB32FromProps(interlaced=false)
return v273

