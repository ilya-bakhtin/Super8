import("..\1977-1979.avs")
v195 = LSMASHVideoSource(dst_dir + "v195f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v195o = v195
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 3, clamp: frames before 3 take the GamMac analysis and the stretch points of frame 3, averaging window kept inside head .. tail
v195 = v195.AdjustColorF(head = 3, ou = +0, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 2.1 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v195i = v195
v195 = v195.s8_exprCF(ex_y, ex_u, ex_v)
v195 = v195.s8_autoLevelsCF(head = 3, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v195a = v195i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v195 = v195.s8_offsetUVF(off_u = -10, off_v = -0)
#return v195i.interleave(v195).hist_levels.prefetch
v195 = v195.adjustSize
v195 = v195.assumeFPS(18)
v195 = v195.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v195 = v195.s8_toYUV8      # 8 bit, ordered dither
v195 = v195.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v195.prefetch
#adjustframerate
