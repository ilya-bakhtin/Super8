import("..\1977-1979.avs")
v109 = LSMASHVideoSource(dst_dir + "v109f.mp4").s8_lumaF()      # luma in float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v109o = v109
v109 = v109.s8_autoLevelsF(filterRadius=0, ignore_low=0.003, ignore_high=0.003, head = 2)    # start-frame fix (2026-12-25): frames before 2 take frame 2's points
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.3 / G0^ 1.0 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v109i = v109
v109 = v109.s8_exprF(ex_y)
v109 = v109.s8_autoLevelsF(filterRadius=9, ignore_low=0, ignore_high=0.009)    # low end stays at 16, as in 8 bit
#v109a = v109i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v109i.interleave(v109).hist_levels.prefetch
v109 = v109.adjustSize
v109 = v109.s8_toYV24      # 8 bit, ordered dither
v109 = v109.assumeFPS(18)
v109 = v109.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v109.prefetch
#adjustframerate
