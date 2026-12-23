import("..\..\common.avs")
global s8_clip = "v269"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v269 = LSMASHVideoSource(dst_dir + "v269m.mp4")
v269 = v269.ConvertToRGB32FromProps(interlaced=false)
return v269

