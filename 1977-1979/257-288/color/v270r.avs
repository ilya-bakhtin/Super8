import("..\1977-1979.avs")
v270 = LSMASHVideoSource(dst_dir + "v270f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v270o = v270
v270 = v270.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003, head = 8)    # start-frame fix (2026-12-25): frames before 8 take frame 8's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v270i = v270
v270 = v270.s8_exprF(ex_y)
#v270 = v270.s8_autoLevelsF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)    # 8 bit: a no-op after the first; float: would clip the lifted darks
#v270a = v270i.autolevels(filterRadius=0, minRng=0, ignore_low=0.093, ignore_high=0.003, gamma=1.3)
#return v270i.interleave(v270).hist_levels.prefetch
v270 = v270.adjustSize
v270 = v270.s8_toYV24      # 8 bit, ordered dither
v270 = v270.assumeFPS(18)
v270 = v270.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v270.prefetch
#adjustframerate
