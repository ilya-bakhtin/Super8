import("..\..\common.avs")
global s8_clip = "v158"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v158 = LSMASHVideoSource(dst_dir + "v158m.mp4")
v158 = v158.ConvertToRGB32FromProps(interlaced=false)
return v158

