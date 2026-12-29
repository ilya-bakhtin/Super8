import("..\1977-1979.avs")
v167 = LSMASHVideoSource(dst_dir + "v167f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v167o = v167
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 5: frames before 5 take the GamMac analysis and the stretch points of frame 5
v167 = v167.AdjustColorF(head = 5, ou = +4, ov = +0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.9, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 1.5 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v167i = v167
v167 = v167.s8_exprCF(ex_y, ex_u, ex_v)
v167 = v167.s8_autoLevelsCF(head = 5, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v167a = v167i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v167i.interleave(v167).hist_levels.prefetch
v167 = v167.adjustSize
v167 = v167.assumeFPS(18)
v167 = v167.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v167 = v167.s8_toYUV8      # 8 bit, ordered dither
v167 = v167.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v167.prefetch
#adjustframerate
