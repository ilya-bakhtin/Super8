import("..\..\common.avs")
global s8_clip = "v253"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v253 = LSMASHVideoSource(dst_dir + "v253m.mp4")
v253 = v253.ConvertToRGB32FromProps(interlaced=false)
return v253

