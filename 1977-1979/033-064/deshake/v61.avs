import("..\..\common.avs")
global s8_clip = "v61"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v61 = LSMASHVideoSource(dst_dir + "v61m.mp4")
v61 = v61.ConvertToRGB32FromProps(interlaced=false)
return v61

