import("..\..\common.avs")
global s8_clip = "v149"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v149 = LSMASHVideoSource(dst_dir + "v149m.mp4")
v149 = v149.ConvertToRGB32FromProps(interlaced=false)
return v149

