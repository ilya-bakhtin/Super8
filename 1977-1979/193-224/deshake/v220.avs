import("..\..\common.avs")
global s8_clip = "v220"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v220 = LSMASHVideoSource(dst_dir + "v220m.mp4")
v220 = v220.ConvertToRGB32FromProps(interlaced=false)
return v220

