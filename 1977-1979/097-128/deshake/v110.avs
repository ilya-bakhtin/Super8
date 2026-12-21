import("..\..\common.avs")
global s8_clip = "v110"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v110 = LSMASHVideoSource(dst_dir + "v110m.mp4")
v110 = v110.ConvertToRGB32FromProps(interlaced=false)
return v110

