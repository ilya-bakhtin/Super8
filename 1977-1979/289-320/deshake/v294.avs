import("..\..\common.avs")
global s8_clip = "v294"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v294 = LSMASHVideoSource(dst_dir + "v294m.mp4")
v294 = v294.ConvertToRGB32FromProps(interlaced=false)
return v294

