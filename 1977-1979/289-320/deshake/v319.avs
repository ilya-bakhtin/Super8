import("..\..\common.avs")
global s8_clip = "v319"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v319 = LSMASHVideoSource(dst_dir + "v319m.mp4")
v319 = v319.ConvertToRGB32FromProps(interlaced=false)
return v319

