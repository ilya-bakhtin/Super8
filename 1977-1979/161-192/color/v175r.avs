import("..\1977-1979.avs")
v175 = LSMASHVideoSource(dst_dir + "v175f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
b_ex = undefined
v175o = v175
# JOB 28 B (2026-12-29, tests\2026-12-28-colour-batch): one s8_autoLevelsCF over the clip instead of the 2025 scene split, head 4: frames before 4 take the GamMac analysis and the stretch points of frame 4
v175 = v175.AdjustColorF(head = 4, ou = +2, ov = +2, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.5, gam_mac=true, b_expr=b_ex)
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 2.7 / G0^ 1.9 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
v175i = v175
v175 = v175.s8_exprCF(ex_y, ex_u, ex_v)
# 2025: AutoLevels' scene detection split this clip 0 | 1-5; the split is gone since JOB 28 B (the master now levels the start in d)
v175 = v175.s8_autoLevelsCF(head = 4, clamp = true, filterRadius=9, ignore_low=0.003, ignore_high=0.0003)
v175 = v175.s8_blackMatchCF(3, 29)    # cb (user 2026-12-29, tests\2026-12-29-start-black): frames 0-3 take the 2 % luma point 29 = the mean of frames 4-5 (measured on this chain, JOB 31)
#v175a = v175i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#return v175i.interleave(v175).hist_levels.prefetch
v175 = v175.adjustSize
v175 = v175.assumeFPS(18)
v175 = v175.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v175 = v175.s8_toYUV8      # 8 bit, ordered dither
v175 = v175.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v175.prefetch
#adjustframerate
