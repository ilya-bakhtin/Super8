import("..\..\common.avs")
global s8_clip = "v155"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v155 = LSMASHVideoSource(dst_dir + "v155m.mp4")
v155 = v155.ConvertToRGB32FromProps(interlaced=false)
return v155

