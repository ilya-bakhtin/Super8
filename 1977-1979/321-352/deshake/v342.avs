import("..\..\common.avs")
global s8_clip = "v342"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v342 = LSMASHVideoSource(dst_dir + "v342m.mp4")
v342 = v342.ConvertToRGB32FromProps(interlaced=false)
return v342

