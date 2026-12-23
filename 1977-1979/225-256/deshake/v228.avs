import("..\..\common.avs")
global s8_clip = "v228"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v228 = LSMASHVideoSource(dst_dir + "v228m.mp4")
v228 = v228.ConvertToRGB32FromProps(interlaced=false)
return v228

