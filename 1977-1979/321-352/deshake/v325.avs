import("..\..\common.avs")
global s8_clip = "v325"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v325 = LSMASHVideoSource(dst_dir + "v325m.mp4")
v325 = v325.ConvertToRGB32FromProps(interlaced=false)
return v325

