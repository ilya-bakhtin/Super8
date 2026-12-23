import("..\..\common.avs")
global s8_clip = "v143"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v143 = LSMASHVideoSource(dst_dir + "v143m.mp4")
v143 = v143.ConvertToRGB32FromProps(interlaced=false)
return v143

