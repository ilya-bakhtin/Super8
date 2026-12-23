import("..\1977-1979.avs")
v256 = LSMASHVideoSource(dst_dir + "v256f.mp4").s8_yuvF()      # float, 8-bit units (f: 12 bit, 2026-12-23)
#v256 = v256.autolevels(input_low = 4, output_low = 0, input_high = 255, output_high = 251, autolevel = false, filterRadius = 0, minRng = 0)
b_ex = undefined
#b_ex = "z x 1.5 * > z y 1.5 * > & z x y + 2. / - 2. / z ?"
#add_width = 200
#v256 = v256.trim(105, -1).loop(v256.frameCount).crop(0, 0, -(v256.width - add_width), 0).stackHorizontal(v256)
#return v256.histogram.prefetch
v256o = v256
#v256 = v256.extractY.autoLevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003).convertToYV24
v256 = v256.AdjustColorF(ou = +0, ov = +0, x=10, y=10, w=-10, h=-10, lo_th=0.004, hi_th=0.004, lock_chan=1, sat=1.3, gam_mac=true, b_expr=b_ex)#,\
#                       bluePoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255",\
#                       redPoints="0,0, 26,0, 40,7, 48,33, 66,57, 86,86, 107,107, 160,160, 160,160, 170,170, 180,180, 200,200, 220,220, 255,255")
#return v256.hist_levels.prefetch
#v256 = v256.expr("x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "x", "x")
ex_pfx = "0.1 P0^ 0.9 P1^ 1. 1.5 / G0^ 2.1 G1^ P0 G0 ^ VP0^ P1 G1 ^ VP1^ VP1 VP0 - D^ "
ex_y = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? 219. * 16. +"
ex_uv = ex_pfx + "x 16. - 219. / V@ P0 < V G0 ^ V P1 > V G1 ^ V P0 - D * P1 P0 - / VP0 + ? ? V 0.001 max / 3. min "
ex_u = "y" #ex_uv + "y 128. - * 128. +"
ex_v = "z" #ex_uv + "z 128. - * 128. +"
#                             V < P0 ? (V ^ G0) : (V > P1 ? (V ^ G1) : (V - P0) * D + P0)
#                     1     1 1     1      2      3      4      5   5     5 4 3     3    3
#v256 = expr(v256.extractY, v256.extractU, v256.extractV, "x 16 - 220 / V@ 0.3 < V 0.4 ^ V 0.3 - 0.5 * 0.3 0.4 ^ + ? 220 * 16 +", "y", "z", format = "YUV444P8")
v256i = v256
# frames 0-1 are 720p donor frames (v0): a scene of their own, as the plugin's scene detection made them in 2025
v256 = v256.trim(0, 1).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003) +\
       v256.trim(2, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)
v256 = v256.s8_exprCF(ex_y, ex_u, ex_v)
v256 = v256.trim(0, 1).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003) +\
       v256.trim(2, 0).s8_autoLevelsCF(filterRadius=9, ignore_low=0.003, ignore_high=0.003)
#v256a = v256i.autolevels(filterRadius=0, minRng=0, ignore_low=0.003, ignore_high=0.003, gamma=1.3)
#v256 = v256.crop(add_width, 0, 0, 0)
#v256i = v256i.crop(add_width, 0, 0, 0)
#v256a = v256a.crop(add_width, 0, 0, 0)
#v256 = v256.autolevels(filterRadius=0, minRng=0, output_low = 8, output_high = 250, input_low = 0, input_high = 255, autolevel = false)
#v256 = v256.colorYUV(off_u = +2, off_v = -2)
#v256 = v256i
#return v256i.interleave(v256).hist_levels.prefetch
v256 = v256.adjustSize
v256 = v256.assumeFPS(18)
v256 = v256.ConvertYUVMatrixF("Rec601", "Rec709")    # AdjustColor returns BT.601 (its way back, as in 2025): exact conversion to the BT.709 of the tags
v256 = v256.s8_toYUV8      # 8 bit, ordered dither
v256 = v256.propSet("_Matrix", 1).propSet("_ColorRange", 1).propSet("_Primaries", 1).propSet("_Transfer", 1)  # BT.709 tv range (autoLevels drops frame props)
return v256.prefetch
#adjustframerate
