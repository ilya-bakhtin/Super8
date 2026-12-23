import("..\..\common.avs")
global s8_clip = "v163"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v163 = LSMASHVideoSource(dst_dir + "v163m.mp4")
v163 = v163.ConvertToRGB32FromProps(interlaced=false)
return v163

