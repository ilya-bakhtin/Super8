import("..\..\common.avs")
global s8_clip = "v79"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v79 = LSMASHVideoSource(dst_dir + "v79m.mp4")
v79 = v79.ConvertToRGB32FromProps(interlaced=false)
return v79

