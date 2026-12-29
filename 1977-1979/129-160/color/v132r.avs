import("..\1977-1979.avs")
v132 = LSMASHVideoSource(dst_dir + "v132f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v132o = v132
#return v132.histogram.prefetch
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): head 1, clamp: frames before 1 take the GamMac analysis and the stretch points of frame 1, averaging window kept inside head .. tail
v132 = v132.AdjustColorF(head = 1, ou = +2, ov = -0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)#,\
#return v132.crop(500, 200, -400, -200).histogram.prefetch
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.7 / G0^ 1.7 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v132i = v132
v132 = v132.s8_exprCF(ex_y, ex_u, ex_v)
v132 = v132.s8_autoLevelsCF(head = 1, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.003, border_l=10, border_r=10)
v132 = v132.s8_levelsCF(input_low = 0, output_low = 4, input_high = 255, output_high = 240)
#v132a = v132i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v132 = v132.s8_offsetUVF(off_u = -2, off_v = -2)
#return v132.histogram.prefetch
#return v132i.interleave(v132).hist_levels.prefetch
v132 = v132.adjustSize
v132 = v132.assumeFPS(18)
v132 = v132.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v132 = v132.s8_toYUV8      # 8 bit, ordered dither
v132 = v132.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v132.prefetch
#adjustframerate
