import("..\..\common.avs")
global s8_clip = "v22"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v22 = LSMASHVideoSource(dst_dir + "v22m.mp4")
v22 = v22.ConvertToRGB32FromProps(interlaced=false)
return v22

