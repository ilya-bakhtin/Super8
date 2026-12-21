import("..\..\common.avs")
global s8_clip = "v123"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v123 = LSMASHVideoSource(dst_dir + "v123m.mp4")
v123 = v123.ConvertToRGB32FromProps(interlaced=false)
return v123

