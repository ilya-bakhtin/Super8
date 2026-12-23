import("..\..\common.avs")
global s8_clip = "v159"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v159 = LSMASHVideoSource(dst_dir + "v159m.mp4")
v159 = v159.ConvertToRGB32FromProps(interlaced=false)
return v159

