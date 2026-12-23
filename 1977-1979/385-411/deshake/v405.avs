import("..\..\common.avs")
global s8_clip = "v405"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v405 = LSMASHVideoSource(dst_dir + "v405m.mp4")
v405 = v405.ConvertToRGB32FromProps(interlaced=false)
return v405

