import("..\..\common.avs")
global s8_clip = "v329"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v329 = LSMASHVideoSource(dst_dir + "v329m.mp4")
v329 = v329.ConvertToRGB32FromProps(interlaced=false)
return v329

