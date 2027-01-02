# 1977-1979 final film: every clip to 60 fps by RIFE at its 2019 rate, plus a blank audio track (the TV shows a banner
# for video-only files). One section per render: final\1977-1979-NNN-MMM.avs sets global c8_section and imports this
# file; render-final.bat renders the 13 sections on one machine (RIFE gives the same frames only on the same GPU)
# and joins them. c8_section = "all" builds the whole film in one script (RAM estimated ~18 GB; not tried).
# Rates (user 2027-01-02: the rates of the 2019 render): vNNN.FR(r) = the 2019 part scripts' assumefps(r), .FR = 18,
# 24 = no conversion in 2019 (seiki15 JOB 35, tests\2027-01-02-rates: the 2019 render rebuilt from its part scripts;
# the 720p blocks of 1977-1979.avs have the same rates, except v239). No 2019 rate (the 2019 render left them out):
# v59, v117, v214-v225, v316 = 18 (user), v325 = 12 (as both neighbours). v153-v155 are left out (as in 2025).

rife_dll = "C:\Program Files (x86)\AviSynth+\plugins64\rife\RIFE.dll"
rife_dll = Exist(rife_dll) ? rife_dll : "D:\Program Files (x86)\AviSynth+\plugins64\rife\RIFE.dll"    # seiki15
LoadPlugin(rife_dll)    # model = 69 needs RIFE with models 0-73 (laptop, seiki15 from 2026-12-19); RIFE 1.2 has 0-55

# mvtools (FrameRateConverter in FR_MVT): fixed avstp thread count = the same frames on every machine; see common.avs
avstp_threads = BlankClip(length = 1).avstp_set_threads(6)

Import(ScriptDir() + "clips.avs")

/*
function FR(clip c, string "preset_p", string "output_p", int "blksize_p", int "fps")
{
    c = c.assumeFPS(18)
#return c
    preset_p = Default(preset_p, "Slow")
    output_p = Default(output_p, "Flow")
    blksize_p = Default(blksize_p, 12)
    fps = Default(fps, 60)
    c = c.FrameRateConverter(Output=output_p, Preset=preset_p, NewNum=fps, NewDen=1, blksize=blksize_p)#, Dct=1, DctRe=1)#, stp=false)
    return c.assumeFPS(fps)
}
*/
function FR_MVT(clip c, string "preset_p", string "output_p", int "blksize_p", int "fps", int "fps_in")
{
    c = c.assumeFPS(Default(fps_in, 18))    # the clip's rate (2019)
#return c
    preset_p = Default(preset_p, "Slow")
    output_p = Default(output_p, "Flow")
    blksize_p = Default(blksize_p, 12)
    fps = Default(fps, 60)
    c = c.FrameRateConverter(Output=output_p, Preset=preset_p, NewNum=fps, NewDen=1, blksize=blksize_p)#, Dct=1, DctRe=1)#, stp=false)
    c = c.ConvertToYV12()    # as FR_RIFE: the clips are spliced, and sharp output is YV24 (from 001-032 on)
    return c.assumeFPS(fps)
}

function FR_RIFE(clip c, int "fps", int "model", int "fps_in")
{
    model = Default(model, 12)
    fps = Default(fps, 60)

    last = c.frameCount - 1

    fps_in = Default(fps_in, 18)    # the clip's rate (2019): fps / fps_in frames out per frame in

#    rem = last - last/3*3
#    rem = rem == 0 ? 0 : 3 - rem
    num = ContinuedNumerator(fps, fps_in)
    den = ContinuedDenominator(fps, fps_in)
    rem = (den - last % den) % den

    c = c.loop(rem + 1, last, last)
    c = c.assumeFPS(fps_in)
    rate = c.FrameRate
#return c

    c = c.ConvertToPlanarRGB().ConvertBits(32)
#    c = c.RIFE(gpu_thread = 2, sc_threshold = 1, factor_num = fps, factor_den = int(rate), model = model)
    # gpu_thread 1: the laptop's Radeon allows 2, seiki15's Intel UHD 630 only 1 (1 compute queue); on the laptop 1 and 2 give
    # the same frames at the same speed (2026-12-19, 1520x1080, model 69: 0.45-0.53 s/frame)
    c = c.RIFE(gpu_thread = 1, factor_num = num, factor_den = den, model = model)
    c = c.ConvertBits(8, dither=1)
    # back with BT.709, the matrix ConvertToPlanarRGB read from the clip (the sharp output is tagged BT.709 tv); the default
    # (BT.601) left B&W unchanged but would shift colours: Y up to 19, U 9 levels off on a synthetic colour clip (2026-12-21)
    c = c.ConvertToYV12(matrix = "Rec709")

    c = c.trim(0, last * fps / int(rate))

    return c.assumeFPS(fps)
}

function FR(clip c, int "fps_in", int "model")
{
#return c.assumeFPS(18)
    model = Default(model, 69)
    r = c.FR_RIFE(model = model, fps_in = Default(fps_in, 18))
    return r

#    return r.trim(0, r.frameCount - 4)
#    return r.trim(0, r.frameCount - 4) +\
#           c.FR_MVT.trim(r.frameCount - 1, -1)
}
#return v006.FR_MVT()#(model=48)
#return v002.FR(model=69).interleave(v002.FR(model=58)).prefetch

f = 0    # no clip yet
if (c8_want("001-032")) {
g = v001.FR + v002.FR + v003.FR + v004.FR + v005.FR + v006.FR_MVT + v007.FR + v008.FR + v009.FR + v010.FR +\
    v011.FR + v012.FR + v013.FR + v014.FR + v015.FR + v016.FR + v017.FR + v018.FR + v019.FR + v020.FR +\
    v021.FR + v022.FR + v023.FR + v024.FR + v025.FR + v026.FR + v027.FR + v028.FR + v029.FR + v030.FR +\
    v031.FR + v032.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("033-064")) {
g = v033.FR + v034.FR + v035.FR + v036.FR + v037.FR + v038.FR + v039.FR + v040.FR + v041.FR + v042.FR +\
    v043.FR + v044.FR + v045.FR + v046.FR + v047.FR + v048.FR + v049.FR + v050.FR + v051.FR + v052.FR +\
    v053.FR + v054.FR + v055.FR + v056.FR + v057.FR + v058.FR + v059.FR + v060.FR + v061.FR + v062.FR +\
    v063.FR + v064.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("065-096")) {
g = v065.FR + v066.FR + v067.FR + v068.FR + v069.FR + v070.FR + v071.FR + v072.FR + v073.FR + v074.FR +\
    v075.FR + v076.FR + v077.FR + v078.FR + v079.FR + v080.FR + v081.FR + v082.FR + v083.FR + v084.FR +\
    v085.FR + v086.FR + v087.FR + v088.FR + v089.FR + v090.FR + v091.FR + v092.FR + v093.FR + v094.FR +\
    v095.FR + v096.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("097-128")) {
g = v097.FR + v098.FR + v099.FR + v100.FR + v101.FR + v102.FR + v103.FR + v104.FR + v105.FR + v106.FR +\
    v107.FR + v108.FR + v109.FR + v110.FR + v111.FR + v112.FR + v113.FR + v114.FR + v115.FR + v116.FR +\
    v117.FR + v118.FR + v119.FR + v120.FR + v121.FR + v122.FR + v123.FR + v124.FR + v125.FR + v126.FR +\
    v127.FR + v128.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("129-160")) {
g = v129.FR + v130.FR + v131.FR + v132.FR(24) + v133.FR(16) + v134.FR + v135.FR(12) + v136.FR(12) + v137.FR(16) + v138.FR(12) +\
    v139.FR(16) + v140.FR(16) + v141.FR(16) + v142.FR(16) + v143.FR(16) + v144.FR(16) + v145.FR + v146.FR(16) + v147.FR(16) + v148.FR +\
    v149.FR(12) + v150.FR(16) + v151.FR(16) + v152.FR(12) + v156.FR(16) + v157.FR(12) + v158.FR + v159.FR + v160.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("161-192")) {
g = v161.FR(16) + v162.FR(12) + v163.FR + v164.FR + v165.FR + v166.FR + v167.FR(12) + v168.FR(12) + v169.FR(12) + v170.FR(12) +\
    v171.FR(16) + v172.FR + v173.FR + v174.FR + v175.FR + v176.FR + v177.FR + v178.FR + v179.FR + v180.FR +\
    v181.FR + v182.FR + v183.FR + v184.FR + v185.FR + v186.FR + v187.FR + v188.FR + v189.FR + v190.FR +\
    v191.FR + v192.FR(16)
f = IsClip(f) ? f + g : g
}
if (c8_want("193-224")) {
g = v193.FR(16) + v194.FR(16) + v195.FR(16) + v196.FR(16) + v197.FR(16) + v198.FR(16) + v199.FR + v200.FR(16) + v201.FR(16) + v202.FR(16) +\
    v203.FR + v204.FR(16) + v205.FR + v206.FR(12) + v207.FR(12) + v208.FR(12) + v209.FR + v210.FR + v211.FR + v212.FR +\
    v213.FR(12) + v214.FR + v215.FR + v216.FR + v217.FR + v218.FR + v219.FR + v220.FR + v221.FR + v222.FR +\
    v223.FR + v224.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("225-256")) {
g = v225.FR + v226.FR + v227.FR + v228.FR + v229.FR + v230.FR + v231.FR + v232.FR(16) + v233.FR(16) + v234.FR(12) +\
    v235.FR(16) + v236.FR(12) + v237.FR + v238.FR(16) + v239.FR(16) + v240.FR + v241.FR(12) + v242.FR(12) + v243.FR(12) + v244.FR(12) +\
    v245.FR(12) + v246.FR(12) + v247.FR(16) + v248.FR(16) + v249.FR(16) + v250.FR(12) + v251.FR(12) + v252.FR(16) + v253.FR(16) + v254.FR +\
    v255.FR(12) + v256.FR(16)
f = IsClip(f) ? f + g : g
}
if (c8_want("257-288")) {
g = v257.FR(16) + v258.FR(16) + v259.FR + v260.FR(16) + v261.FR(16) + v262.FR(16) + v263.FR(16) + v264.FR(16) + v265.FR(16) + v266.FR +\
    v267.FR + v268.FR + v269.FR + v270.FR(16) + v271.FR + v272.FR(12) + v273.FR(16) + v274.FR + v275.FR + v276.FR +\
    v277.FR(12) + v278.FR + v279.FR + v280.FR(12) + v281.FR + v282.FR + v283.FR + v284.FR + v285.FR + v286.FR +\
    v287.FR + v288.FR(16)
f = IsClip(f) ? f + g : g
}
if (c8_want("289-320")) {
g = v289.FR(12) + v290.FR(12) + v291.FR(12) + v292.FR(12) + v293.FR(14) + v294.FR(12) + v295.FR(12) + v296.FR(12) + v297.FR(12) + v298.FR(12) +\
    v299.FR + v300.FR + v301.FR + v302.FR + v303.FR + v304.FR + v305.FR + v306.FR(12) + v307.FR + v308.FR(16) +\
    v309.FR(16) + v310.FR(14) + v311.FR(16) + v312.FR(12) + v313.FR(12) + v314.FR(16) + v315.FR(12) + v316.FR + v317.FR + v318.FR +\
    v319.FR(12) + v320.FR(16)
f = IsClip(f) ? f + g : g
}
if (c8_want("321-352")) {
g = v321.FR(16) + v322.FR(16) + v323.FR + v324.FR(12) + v325.FR(12) + v326.FR(12) + v327.FR(12) + v328.FR(12) + v329.FR(12) + v330.FR(12) +\
    v331.FR(12) + v332.FR(12) + v333.FR(12) + v334.FR(12) + v335.FR(12) + v336.FR(12) + v337.FR(8) + v338.FR(12) + v339.FR(16) + v340.FR(16) +\
    v341.FR + v342.FR + v343.FR + v344.FR + v345.FR + v346.FR + v347.FR(16) + v348.FR + v349.FR + v350.FR +\
    v351.FR + v352.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("353-384")) {
g = v353.FR + v354.FR + v355.FR + v356.FR + v357.FR + v358.FR + v359.FR + v360.FR + v361.FR + v362.FR +\
    v363.FR + v364.FR + v365.FR + v366.FR + v367.FR + v368.FR + v369.FR + v370.FR + v371.FR + v372.FR +\
    v373.FR + v374.FR(16) + v375.FR + v376.FR + v377.FR(16) + v378.FR(16) + v379.FR + v380.FR + v381.FR + v382.FR +\
    v383.FR + v384.FR
f = IsClip(f) ? f + g : g
}
if (c8_want("385-411")) {
g = v385.FR + v386.FR + v387.FR(16) + v388.FR + v389.FR(16) + v390.FR(16) + v391.FR + v392.FR(16) + v393.FR(16) + v394.FR(12) +\
    v395.FR(16) + v396.FR(16) + v397.FR + v398.FR + v399.FR + v400.FR + v401.FR + v402.FR + v403.FR + v404.FR +\
    v405.FR + v406.FR + v407.FR + v408.FR + v409.FR + v410.FR + v411.FR
f = IsClip(f) ? f + g : g
}
Assert(IsClip(f), "final.avs: no such section: " + c8_section)

va = BlankClip(f, audio_rate = 48000, channels = 2).killVideo
last = f.audioDub(va)

return last.Prefetch(2)
