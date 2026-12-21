import("..\..\common.avs")
global s8_clip = "v86"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v86 = LSMASHVideoSource(dst_dir + "v86m.mp4")
v86 = v86.ConvertToRGB32FromProps(interlaced=false)
return v86

