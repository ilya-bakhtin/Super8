import("..\1977-1979.avs")
v189 = LSMASHVideoSource(dst_dir + "v189f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v189o = v189
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 3, clamp: frames before 3 take the GamMac analysis and the stretch points of frame 3, averaging window kept inside head .. tail
v189 = v189.AdjustColorF(head = 3, ou = +0, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.15 P0^ 0.9 P1^ 1. 2.5 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v189i = v189
v189 = v189.s8_exprCF(ex_y, ex_u, ex_v)
v189 = v189.s8_autoLevelsCF(head = 3, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v189a = v189i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v189 = v189.s8_offsetUVF(off_u = -6, off_v = -2)
#return v189i.interleave(v189).hist_levels.prefetch
v189 = v189.adjustSize
v189 = v189.assumeFPS(18)
v189 = v189.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v189 = v189.s8_toYUV8      # 8 bit, ordered dither
v189 = v189.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v189.prefetch
#adjustframerate
