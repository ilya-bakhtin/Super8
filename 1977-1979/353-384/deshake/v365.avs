import("..\..\common.avs")
global s8_clip = "v365"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v365 = LSMASHVideoSource(dst_dir + "v365m.mp4")
v365 = v365.ConvertToRGB32FromProps(interlaced=false)
return v365

