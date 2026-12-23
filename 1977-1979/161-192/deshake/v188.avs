import("..\..\common.avs")
global s8_clip = "v188"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v188 = LSMASHVideoSource(dst_dir + "v188m.mp4")
v188 = v188.ConvertToRGB32FromProps(interlaced=false)
return v188

