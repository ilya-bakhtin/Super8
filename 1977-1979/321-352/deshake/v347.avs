import("..\..\common.avs")
global s8_clip = "v347"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v347 = LSMASHVideoSource(dst_dir + "v347m.mp4")
v347 = v347.ConvertToRGB32FromProps(interlaced=false)
return v347

