import("..\..\common.avs")
global s8_clip = "v320"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v320 = LSMASHVideoSource(dst_dir + "v320m.mp4")
v320 = v320.ConvertToRGB32FromProps(interlaced=false)
return v320

