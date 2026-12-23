import("..\..\common.avs")
global s8_clip = "v312"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v312 = LSMASHVideoSource(dst_dir + "v312m.mp4")
v312 = v312.ConvertToRGB32FromProps(interlaced=false)
return v312

