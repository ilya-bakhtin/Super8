import("..\..\common.avs")
global s8_clip = "v40"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v40 = LSMASHVideoSource(dst_dir + "v40m.mp4")
v40 = v40.ConvertToRGB32FromProps(interlaced=false)
return v40

