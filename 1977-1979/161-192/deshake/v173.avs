import("..\..\common.avs")
global s8_clip = "v173"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v173 = LSMASHVideoSource(dst_dir + "v173m.mp4")
v173 = v173.ConvertToRGB32FromProps(interlaced=false)
return v173

