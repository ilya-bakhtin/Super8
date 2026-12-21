import("..\..\common.avs")
global s8_clip = "v126"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v126 = LSMASHVideoSource(dst_dir + "v126m.mp4")
v126 = v126.ConvertToRGB32FromProps(interlaced=false)
return v126

