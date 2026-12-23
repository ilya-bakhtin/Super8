import("..\..\common.avs")
global s8_clip = "v274"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v274 = LSMASHVideoSource(dst_dir + "v274m.mp4")
v274 = v274.ConvertToRGB32FromProps(interlaced=false)
return v274

