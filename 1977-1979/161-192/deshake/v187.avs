import("..\..\common.avs")
global s8_clip = "v187"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v187 = LSMASHVideoSource(dst_dir + "v187m.mp4")
v187 = v187.ConvertToRGB32FromProps(interlaced=false)
return v187

