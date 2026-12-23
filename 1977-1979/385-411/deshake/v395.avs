import("..\..\common.avs")
global s8_clip = "v395"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v395 = LSMASHVideoSource(dst_dir + "v395m.mp4")
v395 = v395.ConvertToRGB32FromProps(interlaced=false)
return v395

