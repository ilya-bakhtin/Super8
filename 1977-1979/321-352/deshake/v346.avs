import("..\..\common.avs")
global s8_clip = "v346"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v346 = LSMASHVideoSource(dst_dir + "v346m.mp4")
v346 = v346.ConvertToRGB32FromProps(interlaced=false)
return v346

