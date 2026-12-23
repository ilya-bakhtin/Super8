import("..\..\common.avs")
global s8_clip = "v214"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v214 = LSMASHVideoSource(dst_dir + "v214m.mp4")
v214 = v214.ConvertToRGB32FromProps(interlaced=false)
return v214

