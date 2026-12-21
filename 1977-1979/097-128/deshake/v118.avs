import("..\..\common.avs")
global s8_clip = "v118"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v118 = LSMASHVideoSource(dst_dir + "v118m.mp4")
v118 = v118.ConvertToRGB32FromProps(interlaced=false)
return v118

