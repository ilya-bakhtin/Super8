import("..\..\common.avs")
global s8_clip = "v351"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v351 = LSMASHVideoSource(dst_dir + "v351m.mp4")
v351 = v351.ConvertToRGB32FromProps(interlaced=false)
return v351

