import("..\..\common.avs")
global s8_clip = "v402"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v402 = LSMASHVideoSource(dst_dir + "v402m.mp4")
v402 = v402.ConvertToRGB32FromProps(interlaced=false)
return v402

