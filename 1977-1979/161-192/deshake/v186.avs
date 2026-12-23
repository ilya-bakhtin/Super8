import("..\..\common.avs")
global s8_clip = "v186"    # build only the block of this clip in the batch master (s8_want, s8_functions.avs)
import("..\1977-1979.avs")
#v186 = LSMASHVideoSource(dst_dir + "v186m.mp4")
v186 = v186.ConvertToRGB32FromProps(interlaced=false)
return v186

