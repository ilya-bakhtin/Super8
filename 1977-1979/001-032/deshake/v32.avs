import("..\..\common.avs")
global s8_clip = "v32"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v32 = LSMASHVideoSource(dst_dir + "v32m.mp4")
v32 = v32.ConvertToRGB32FromProps(interlaced=false)
return v32

