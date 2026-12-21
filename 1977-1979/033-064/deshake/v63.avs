import("..\..\common.avs")
global s8_clip = "v63"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v63 = LSMASHVideoSource(dst_dir + "v63m.mp4")
v63 = v63.ConvertToRGB32FromProps(interlaced=false)
return v63

