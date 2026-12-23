import("..\..\common.avs")
global s8_clip = "v189"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v189 = LSMASHVideoSource(dst_dir + "v189m.mp4")
v189 = v189.ConvertToRGB32FromProps(interlaced=false)
return v189

