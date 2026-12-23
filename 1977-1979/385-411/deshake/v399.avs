import("..\..\common.avs")
global s8_clip = "v399"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v399 = LSMASHVideoSource(dst_dir + "v399m.mp4")
v399 = v399.ConvertToRGB32FromProps(interlaced=false)
return v399

