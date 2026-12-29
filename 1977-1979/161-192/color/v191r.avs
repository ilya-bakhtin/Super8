import("..\1977-1979.avs")
v191 = LSMASHVideoSource(dst_dir + "v191f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
v191a = LSMASHVideoSource(dst_dir + "v191d.mp4").s8_yuvF()      # GamMac analyses the d (before the dust filter and SMDegrain): on the smoother lossless f it stretched differently than in 2025 (user 2026-12-27, tests\2026-12-27-old-look)
b_ex = undefined
v191o = v191
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): one s8_autoLevelsCF over the clip instead of the 2025 scene split, head 3: frames before 3 take the GamMac analysis and the stretch points of frame 3
v191 = v191.AdjustColorF(head = 3, ana = v191a, ou = +0, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.7, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.15 P0^ 0.9 P1^ 1. 2.5 / G0^ 2.1 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v191i = v191
v191 = v191.s8_exprCF(ex_y, ex_u, ex_v)
# 2025: AutoLevels' scene detection split this clip 0 | 1-45; the split is gone since JOB 28 B (the master now levels the start in d)
v191 = v191.s8_autoLevelsCF(head = 3, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
#v191a = v191i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
v191 = v191.s8_offsetUVF(off_u = -8, off_v = -4)
#return v191i.interleave(v191).hist_levels.prefetch
v191 = v191.adjustSize
v191 = v191.assumeFPS(18)
v191 = v191.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v191 = v191.s8_toYUV8      # 8 bit, ordered dither
v191 = v191.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v191.prefetch
#adjustframerate
