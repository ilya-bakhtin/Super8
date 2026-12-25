import("..\1977-1979.avs")
v76 = LSMASHVideoSource(dst_dir + "v76f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v76o = v76
v76 = v76.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003, head = 3)    # start-frame fix (2026-12-25): frames before 3 take frame 3's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.9 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v76i = v76
v76 = v76.s8_exprF(ex_y)
#v76 = v76.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v76a = v76i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v76i.interleave(v76).hist_levels.prefetch
v76 = v76.adjustSize
v76 = v76.s8_toYV24      # 8 bit, ordered dither
v76 = v76.assumeFPS(18)
v76 = v76.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v76.prefetch
#adjustframerate
