import("..\..\common.avs")
global s8_clip = "v67"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v67 = LSMASHVideoSource(dst_dir + "v67m.mp4")
v67 = v67.ConvertToRGB32FromProps(interlaced=false)
return v67

