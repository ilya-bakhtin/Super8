import("..\..\common.avs")
global s8_clip = "v377"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v377 = LSMASHVideoSource(dst_dir + "v377m.mp4")
v377 = v377.ConvertToRGB32FromProps(interlaced=false)
return v377

