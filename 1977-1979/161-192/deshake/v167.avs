import("..\..\common.avs")
global s8_clip = "v167"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v167 = LSMASHVideoSource(dst_dir + "v167m.mp4")
v167 = v167.ConvertToRGB32FromProps(interlaced=false)
return v167

