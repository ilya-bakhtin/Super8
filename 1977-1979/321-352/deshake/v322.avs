import("..\..\common.avs")
global s8_clip = "v322"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v322 = LSMASHVideoSource(dst_dir + "v322m.mp4")
v322 = v322.ConvertToRGB32FromProps(interlaced=false)
return v322

