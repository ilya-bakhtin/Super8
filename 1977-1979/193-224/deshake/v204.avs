import("..\..\common.avs")
global s8_clip = "v204"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v204 = LSMASHVideoSource(dst_dir + "v204m.mp4")
v204 = v204.ConvertToRGB32FromProps(interlaced=false)
return v204

