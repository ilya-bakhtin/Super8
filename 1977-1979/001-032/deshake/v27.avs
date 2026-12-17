import("..\..\common.avs")
global s8_clip = "v27"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v27 = LSMASHVideoSource(dst_dir + "v27m.mp4")
v27 = v27.ConvertToRGB32FromProps(interlaced=false)
return v27

