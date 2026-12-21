import("..\..\common.avs")
global s8_clip = "v64"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v64 = LSMASHVideoSource(dst_dir + "v64m.mp4")
v64 = v64.ConvertToRGB32FromProps(interlaced=false)
return v64

