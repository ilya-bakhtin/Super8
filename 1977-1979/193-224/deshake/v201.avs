import("..\..\common.avs")
global s8_clip = "v201"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v201 = LSMASHVideoSource(dst_dir + "v201m.mp4")
v201 = v201.ConvertToRGB32FromProps(interlaced=false)
return v201

