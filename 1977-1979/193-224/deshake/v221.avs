import("..\..\common.avs")
global s8_clip = "v221"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v221 = LSMASHVideoSource(dst_dir + "v221m.mp4")
v221 = v221.ConvertToRGB32FromProps(interlaced=false)
return v221

