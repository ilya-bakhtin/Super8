rife_dll = "C:\Program Files (x86)\AviSynth+\plugins64\rife\RIFE.dll"
rife_dll = Exist(rife_dll) ? rife_dll : "D:\Program Files (x86)\AviSynth+\plugins64\rife\RIFE.dll"    # seiki15
LoadPlugin(rife_dll)    # model = 69 needs RIFE with models 0-73 (laptop, seiki15 from 2026-12-19); RIFE 1.2 has 0-55

# mvtools (FrameRateConverter, FR_MVT): fixed avstp thread count = the same frames on every machine; see common.avs
# (this script imports nothing)
avstp_threads = BlankClip(length = 1).avstp_set_threads(6)

dir = "\\seiki5\n\Media\video\Super8\wrk\1977-1979\"

v001 = LSMASHVideoSource(dir + "v1r.mp4").assumeFPS(18)

#################
v0 = LSMASHVideoSource("\\seiki5\n\Media\Video\1- готовые_фильмы\1977-1990\1977-1979\11214 Bakhtin 02 S8.720p.mov-00-04.avi.mp4") +\
     LSMASHVideoSource("\\seiki5\n\Media\Video\1- готовые_фильмы\1977-1990\1977-1979\11214 Bakhtin 02 S8.720p.mov-05-10.avi.mp4") +\
     LSMASHVideoSource("\\seiki5\n\Media\Video\1- готовые_фильмы\1977-1990\1977-1979\11214 Bakhtin 02 S8.720p.mov-11-13.avi.mp4") +\
     LSMASHVideoSource("\\seiki5\n\Media\Video\1- готовые_фильмы\1977-1990\1977-1979\11214 Bakhtin 02 S8.720p.mov-13-15.avi.mp4")
v0 = v0.spline64Resize(1920, 1080)
dl = (v0.width - v001.width)/2
dr = (v0.width - v001.width) - dl
v0 = v0.crop(dl, 0, -dr, 0)
#v0 = v0.assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16)
#return v0.info
v0org = v0
v0 = v0.info(align = 8)

/*
v0 = v0.trim(0, 8694).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(8695, 8761).assumeFps(18) +\
     v0.trim(8762, 8937).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(8938, 9062).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(9063, 9343).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(9344, 9516).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(9517, 9830).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(9831, 9951).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(9952, 10147).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10148, 10212).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10213, 10246).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10247, 10283).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10284, 10371).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10372, 10444).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10445, 10509).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(10510, 10541).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10542, 10594).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10595, 10787).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(10788, 10900).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10901, 10920).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(10921, 11080).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11081, 11309).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11310, 11350).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11351, 11385).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11386, 11459).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(11460, 11497).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11498, 11544).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11545, 11647).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(11648, 11710).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11711, 11719).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11720, 11730).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11731, 11759).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11760, 11778).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(11779, 12711).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16) +\
     v0.trim(12712, 12797).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) #+\
v0raw = v0
v0 = v0.trim(12798, 12807).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(12808, 12836).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(12837, 12864).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(12865, 12871).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(12872, 13004).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13005, 13060).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13061, 13194).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13195, 13216).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13217, 13388).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13389, 13411).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13412, 13485).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13486, 13624).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13625, 13749).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13750, 13794).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13795, 13888).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13889, 13899).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(13900, 14080).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14081, 14139).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14140, 14464).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14465, 14609).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14610, 14646).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14647, 14663).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14664, 14724).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14725, 14753).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14754, 14784).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14785, 14834).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(14835, 15058).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15059, 15115).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15116, 15332).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15333, 15391).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15392, 15592).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15593, 15671).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15672, 15830).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(15831, 16036).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16037, 16173).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16174, 16265).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16266, 16458).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16459, 16653).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16654, 16789).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16790, 16982).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(16983, 17128).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17129, 17189).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) #+\
v0 = v0.blankClip(length = 9223) + v0
vB = v0
v0 = v0raw
v0 = v0.trim(17190, 17304).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17305, 17326).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17327, 17497).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17498, 17534).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17535, 17613).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17614, 17902).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(17903, 18065).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18066, 18238).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18239, 18549).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18550, 18624).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18625, 18689).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18690, 18762).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18763, 18793).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18794, 18837).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18838, 18887).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18888, 18942).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(18943, 19063).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(19064, 19519).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(19520, 19676).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(19677, 19878).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(19879, 20049).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(20050, 20821).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(20822, 21213).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21214, 21540).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21541, 21641).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21642, 21750).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21751, 21835).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21836, 21983).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=14, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(21984, 22008).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(22009, 22191).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
*/
/*   v0.trim(22192, 22282).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
/*   v0.trim(22283, 22370).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
/*   v0.trim(22371, 22394).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
/*
     v0.trim(22192, 22394).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(22395, 23306).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(23307, 23455).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(23456, 23672).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(23673, 23778).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(23779, 23926).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(23927, 24079).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=14, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24080, 24135).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24136, 24222).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24223, 24333).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24334, 24475).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24476, 24570).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24571, 24647).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24648, 24746).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(24747, 25000).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) #+\
v0 = v0.blankClip(length = 12016) + v0
v0 = vB + v0.trim(12016, 0)    # 225-256 runs across blocks B and C: B (vB, 12016 frames with its pad) + C

#return v0.trim(30944, 31082).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16)
v0 = v0.trim(25001, 25125).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(25126, 25210).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(25211, 25285).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(25286, 26510).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(26511, 26541).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=8, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(26542, 26592).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(26593, 26706).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(26707, 27551).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(27552, 27742).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(27743, 30943).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(30944, 31082).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(31083, 31214).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(31215, 31278).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(31279, 31393).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(31394, 32145).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18)
#     v0.trim(32146, 0).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18)
v0 = v0.blankClip(length = 17138) + v0
*/

v0 = v0.trim(32146, 32238).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(32240, 32404).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(32405, 32504).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(32505, 32595).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(32596, 32797).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(32798, 33006).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33007, 33220).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33221, 33234).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33235, 33425).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33426, 33432).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33433, 33595).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33596, 33774).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=16, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33775, 33881).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18).Loop(2, 79, 79) +\
     v0.trim(33882, 33967).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(33968, 34108).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34109, 34117).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34118, 34128).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34129, 34186).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34187, 34296).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18).Loop(2, 81, 81) +\
     v0.trim(34297, 34382).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34383, 34469).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18).Loop(2, 64, 64) +\
     v0.trim(34470, 34536).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34537, 34665).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34666, 34775).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34776, 34872).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34873, 34907).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18) +\
     v0.trim(34908, 34926).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18)
v0 = v0.blankClip(length = 22098) + v0

# 12808, 12837, 12865, 12872, 13005, 13061, 13195, 13217, 13389, 13412, 13486, 13625, 13750, 13795, 13889, 13900,
# 13943, 13996, 14038, 14081, 14140, 14167, 14465, 14610, 14647, 14664, 14725, 14754, 14785, 14835, 14840, 15059,
# 15116, 15333, 15392, 15593, 15672, 15831, 16037, 16174, 16266, 16459, 16654, 16790, 16983, 17129, 17190, 17248,
# 17264, 17305, 17327, 17498, 17535, 17614, 17903, 18066, 18239, 18550, 18625, 18690, 18763, 18794, 18838, 18888,
#        12539 mama v kuchne                                                                        13626 agitpunkt
# 18943, 19064, 19345, 19415, 19520, 19677, 19798, 19879, 20050, 20148, 20235, 20322, 20439, 20552, 20691, 20822,
#             18     18     18     12     18     18     12     18     18     18     18     18     18     18
# 21214, 21541, 21642, 21751, 21836, 21984, 22009, 22192, 22283, 22371, 22395, 22526, 22755, 22811, 23086, 23117,
# 16   12     12     12     12     14     12     12     12     12     12     18     18     18     18     18
# 23190, 23307, 23456, 23673, 23779, 23927, 24080, 24136, 24223, 24334, 24476, 24571, 24625, 24648, 24747, 25001,
# 18   18     12     18     16     16     14     16     12     12     16     12     18     18     12     16
# 25126, 25211, 25286, 25299, 25464, 25489, 25542, 25687, 25818, 26087, 26194, 26343, 26444, 26511, 26542, 26593,
# 16   16 13.mov 18  12     12     12     12     12     12     12     12     12     12     12     8      12
# 26625, 26707, 26905, 27175, 27252, 27409, 27530, 27552, 27743, 27898, 27941, 28075, 28196, 28371, 28473, 28519,
# 16   16     18     18     18     18     18     18     16     18     18     18     18     18
# 28644, 28686, 28877, 29051, 29288, 29509, 29747, 29869, 30006, 30212, 30242, 30320, 30357, 30459, 30525, 30572,
# 30649, 30790, 30944, 31083, 31142, 31215, 31279, 31394, 31519, 31569, 31726, 31849, 32028, 32146, 32239, 32240,
#                    16                   16     16     18     18     18     18     18     18     18     18
# 32405, 32505, 32596, 32798, 33007, 33221, 33235, 33426, 33433, 33596, 33775, 33882, 33968, 34109, 34118, 34129,
# 18v3 16v4   18v5   16v6   16v7   18v8   16v9  16v10   12v11  16v12  16v13
# 34187, 34297, 34383, 34470, 34537, 34666, 34776, 34873, 34908

v0 = v0.trim(3, 27) + v001.trim(25, 30).ConvertToYV12() + v0.trim(28, 0)
v0o = v0
v0o = v0o.info
#return v0o
/*
#v001 - v032
v0 = v0o.trim(0, 255) + v0o.trim(255, 317) + v0o.trim(317, 338) + v0o.trim(338, 402) + v0o.trim(402, 683) + v0o.trim(683, 995) +\
     v0o.trim(995, 1237) + v0o.trim(1237, 1386) + v0o.trim(1386, 1471) + v0o.trim(1471, 1683) + v0o.trim(1683, 1795) +\
     v0o.trim(1795, 2014) + v0o.trim(2014, 2159) + v0o.trim(2159, 2277) + v0o.trim(2277, 2312) + v0o.trim(2312, 2367) +\
     v0o.trim(2367, 0)
# here will be trim(2367, 2532)
*/
/*
# start from v033
# v55 has 27 frames since 2026-12-21 (the 2025 render had 28, frame 19 twice): v0o 3330 no longer shown twice
# v48 has 53 frames since 2026-12-21: the master now ends it before the torn splice (3162), which this script used to cut
# (v048 below); v0o 3149 has no counterpart at the start of v49 and is skipped (user, 2027-01-01). Without it the 720p
# side reached the v52 / v53 cut one frame early (in 2025 the 3149 frame made up for that): v0o 3280 is shown twice
v0 = v0o.trim(2368, 2532) + v0o.trim(2532, 2627) + v0o.trim(2627, 2739) + v0o.trim(2739, 2767) + v0o.trim(2767, 2835) +\
     v0o.trim(2835, 2926) + v0o.trim(2926, 2951) + v0o.trim(2951, 3095) + v0o.trim(3095, 3148) + v0o.trim(3150, 3280) + v0o.trim(3280, 3296) + v0o.trim(3296, 3304) +\
     v0o.trim(3304, 3329) + v0o.trim(3330, 3368) + v0o.trim(3368, 3510) + v0o.trim(3513, 3528) + v0o.trim(3528, 3846) +\
     v0o.trim(3846, 0)
# here will be trim(3846, 4182)

# start from 4173
v0 = v0o.trim(4173, 4182) + v0o.trim(4182, 4200) + v0o.trim(4200, 4331) + v0o.trim(4331, 4722) + v0o.trim(4722, 4755) +\
     v0o.trim(4755, 4821) + v0o.trim(4821, 4847) + v0o.trim(4847, 4865) + v0o.trim(4865, 4895) + v0o.trim(4895, 4914) +\
     v0o.trim(4914, 4971) + v0o.trim(4971, 5031) + v0o.trim(5031, 5054) + v0o.trim(5054, 5073) + v0o.trim(5073, 0)
# at the end will be trim(5073, 5096)

# start from 5074
v0 = v0o.trim(5074, 5096) + v0o.trim(5096, 5303) + v0o.trim(5303, 5345) + v0o.trim(5345, 5409) + v0o.trim(5409, 5432) +\
     v0o.trim(5432, 5470) + v0o.trim(5470, 5621) + v0o.trim(5621, 5699) + v0o.trim(5699, 5753) + v0o.trim(5753, 5829) +\
     v0o.trim(5829, 5877) + v0o.trim(5877, 5903) + v0o.trim(5903, 6219) + v0o.trim(6219, 6283) + v0o.trim(6283, 6309) +\
     v0o.trim(6309, 6397)
# at the end will be trim(6309, 6456)

v0 = v0o.trim(6398, 6456) + v0o.trim(6456, 6488) + v0o.trim(6488, 6523) + v0o.trim(6525, 6592) + v0o.trim(6592, 6707) + v0o.trim(6707, 7238) +\
     v0o.trim(7238, 7473) + v0o.trim(7473, 7699) + v0o.trim(7699, 7734) + v0o.trim(7734, 7949) + v0o.trim(7949, 8198) +\
     v0o.trim(8198, 8263) + v0o.trim(8263, 8271) + v0o.trim(8271, -1)

v0 = v0o.trim(8272, 8348) + v0o.trim(8348, 8380) + v0o.trim(8380, 8397) + v0o.trim(8397, 8560) + v0o.trim(8560, 8646) +\
     v0o.trim(8646, 8755) + v0o.trim(8755, 8824) + v0o.trim(8824, 8885) + v0o.trim(8885, 9059) + v0o.trim(9059, 9122) +\
     v0o.trim(9122, 9225) + v0o.trim(9225, 0)

# the 2019 render has v193-v213 (910 frames) and then goes on with v225 frame 21 (v0o 10131): v214-v224 (158 frames) blank
v0 = v0o.trim(9226, 9251) + v0o.trim(9251, 9401) + v0o.trim(9401, 9646) + v0o.trim(9646, 9701) + v0o.trim(9701, 9996) +\
     v0o.trim(9996, 10067) + v0o.trim(10067, 10129) + v0o.blankClip(length = 158) #+ v0o.blankClip(length = 180) + v0o.trim(10131, 0)

v0 = v0o.blankClip(length = 21) + v0o.trim(10131, 10154) + v0o.trim(10154, 10255) + v0o.trim(10255, 10333) +\
     v0o.trim(10333, 10584) + v0o.trim(10584, 10617) + v0o.trim(10617, 10785) + v0o.trim(10785, 11311) +\
     v0o.trim(11311, 11402) + v0o.trim(11402, 11463) + v0o.trim(11463, 12057) +\
     v0o.blankClip(length = 21) + v0o.trim(12058, 12066)

v0 = v0o.trim(12067, 12996) + v0o.trim(12996, 13189) + v0o.trim(13189, -1) + v0o.trim(13189, 14095) +\
     v0o.trim(14095, 14160) + v0o.trim(14160, 14535) + v0o.trim(14535, 14796) + v0o.trim(14796, -1) #14797) + v0o.trim(14797, 0)

v0 = v0o.trim(14797, -1) + v0o.trim(14797, 15195) + v0o.trim(15195, 15345) + v0o.trim(15347, 15389) + v0o.trim(15392, 15500) +\
     v0o.trim(15500, 15672) + v0o.trim(15674, 15920) + v0o.trim(15920, 15943) + v0o.trim(15943, 16161) + v0o.trim(16161, 16583) +\
     v0o.trim(16583, 16620) + v0o.trim(16620, 16921) + v0o.trim(16921, 17140)

v0 = v0o.trim(17141, 17336) + v0o.trim(17336, 17425) + v0o.trim(17425, 17601) + v0o.trim(17601, -1) + v0o.trim(17601, 17915) +\
     v0o.trim(17915, 18007) + v0o.trim(18007, 18679) + v0o.trim(18679, 18939) + v0o.trim(18939, 19072) + v0o.trim(19072, 19294) + v0o.trim(19294, -1)

v0 = v0o.trim(19295, 19405) + v0o.trim(19405, 19530) + v0o.trim(19530, 19673) + v0o.trim(19673, 19804) + v0o.trim(19804, 20326) +\
     v0o.trim(20326, 20675) + v0o.trim(20675, 20756) + v0o.trim(20756, 20860) + v0o.trim(20860, 21224) + v0o.trim(21224, 21416) +\
     v0o.trim(21416, 21631) + v0o.trim(21631, 21667) + v0o.trim(21667, 21785) + v0o.trim(21785, 22011) + v0o.trim(22011, 22100) + v0o.trim(22100, -1)

*/
v0 = v0o.trim(22101, 22564) + v0o.trim(22564, 22703) + v0o.trim(22703, 22863) + v0o.trim(22863, 22872) + v0o.trim(22872, 22999) +\
     v0o.trim(22999, -1) + v0o.trim(22999, 23231) + v0o.trim(23231, 23488) + v0o.trim(23488, 23496) + v0o.trim(23496, 23687) +\
     v0o.trim(23687, 23752) + v0o.trim(23752, 23982) + v0o.trim(23982, 24055) +\
     v0o.trim(24055, -1).Loop(8) +\
     v0o.trim(24056, 24062).assumeFps(6).FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18).trim(0, 16) +\
     v0o.trim(24062, 24071).assumeFps(9).FrameRateConverter(Output="Flow", Preset="Slow", NewNum=17, NewDen=1, blksize=16).assumeFPS(18).trim(0, 16) +\
     v0o.trim(24071, 24080) +\
     v0o.trim(24082, 24095) + v0o.trim(24095, -1)
# v409: the 720p has no picture for its last 8 frames (2K 73-80), so 24055 (2K 72) is held; v410: stretch retimed
# to the measured positions, last frame cut (JOB 34, 2027-01-02, tests\2027-01-02-v409-sync)
#################
/*
v002 = LSMASHVideoSource(dir + "v2r.mp4").assumeFPS(18)
v003 = LSMASHVideoSource(dir + "v3r.mp4").assumeFPS(18)
v004 = LSMASHVideoSource(dir + "v4r.mp4").assumeFPS(18).trim(1, 0)
v005 = LSMASHVideoSource(dir + "v5r.mp4").assumeFPS(18)
v006 = LSMASHVideoSource(dir + "v6r.mp4").assumeFPS(18)
v007 = LSMASHVideoSource(dir + "v7r.mp4").assumeFPS(18)
v008 = LSMASHVideoSource(dir + "v8r.mp4").assumeFPS(18)
v009 = LSMASHVideoSource(dir + "v9r.mp4").assumeFPS(18)
v010 = LSMASHVideoSource(dir + "v10r.mp4").assumeFPS(18)
v011 = LSMASHVideoSource(dir + "v11r.mp4").assumeFPS(18)
v011 = v011.trim(0, v011.frameCount - 2)
v012 = LSMASHVideoSource(dir + "v12r.mp4").assumeFPS(18)
v013 = LSMASHVideoSource(dir + "v13r.mp4").assumeFPS(18)
v013 = v013.trim(0, v013.frameCount - 2)
v014 = LSMASHVideoSource(dir + "v14r.mp4").assumeFPS(18)
v015 = LSMASHVideoSource(dir + "v15r.mp4").assumeFPS(18)
v016 = LSMASHVideoSource(dir + "v16r.mp4").assumeFPS(18)
v017 = LSMASHVideoSource(dir + "v17r.mp4").assumeFPS(18)
v018 = LSMASHVideoSource(dir + "v18r.mp4").assumeFPS(18)
v019 = LSMASHVideoSource(dir + "v19r.mp4").assumeFPS(18)
v020 = LSMASHVideoSource(dir + "v20r.mp4").assumeFPS(18)
v021 = LSMASHVideoSource(dir + "v21r.mp4").assumeFPS(18)
v022 = LSMASHVideoSource(dir + "v22r.mp4").assumeFPS(18)
v023 = LSMASHVideoSource(dir + "v23r.mp4").assumeFPS(18)
v024 = LSMASHVideoSource(dir + "v24r.mp4").assumeFPS(18)
v025 = LSMASHVideoSource(dir + "v25r.mp4").assumeFPS(18)
v026 = LSMASHVideoSource(dir + "v26r.mp4").assumeFPS(18)
v027 = LSMASHVideoSource(dir + "v27r.mp4").assumeFPS(18)
v028 = LSMASHVideoSource(dir + "v28r.mp4").assumeFPS(18)
v029 = LSMASHVideoSource(dir + "v29r.mp4").assumeFPS(18)
v030 = LSMASHVideoSource(dir + "v30r.mp4").assumeFPS(18)
v031 = LSMASHVideoSource(dir + "v31r.mp4").assumeFPS(18)
v032 = LSMASHVideoSource(dir + "v32r.mp4").assumeFPS(18)

v033 = LSMASHVideoSource(dir + "v33r.mp4").assumeFPS(18)
v034 = LSMASHVideoSource(dir + "v34r.mp4").assumeFPS(18)
v035 = LSMASHVideoSource(dir + "v35r.mp4").assumeFPS(18)
v036 = LSMASHVideoSource(dir + "v36r.mp4").assumeFPS(18)
v037 = LSMASHVideoSource(dir + "v37r.mp4").assumeFPS(18)
v038 = LSMASHVideoSource(dir + "v38r.mp4").assumeFPS(18)
v039 = LSMASHVideoSource(dir + "v39r.mp4").assumeFPS(18)
v040 = LSMASHVideoSource(dir + "v40r.mp4").assumeFPS(18)
v041 = LSMASHVideoSource(dir + "v41r.mp4").assumeFPS(18)
v042 = LSMASHVideoSource(dir + "v42r.mp4").assumeFPS(18)
v043 = LSMASHVideoSource(dir + "v43r.mp4").assumeFPS(18)
v044 = LSMASHVideoSource(dir + "v44r.mp4").assumeFPS(18)
v045 = LSMASHVideoSource(dir + "v45r.mp4").assumeFPS(18)
v046 = LSMASHVideoSource(dir + "v46r.mp4").assumeFPS(18)
v047 = LSMASHVideoSource(dir + "v47r.mp4").assumeFPS(18)
v048 = LSMASHVideoSource(dir + "v48r.mp4").assumeFPS(18)    # 53 frames, ends at 3161 (the torn 3162 is cut in the master)
v049 = LSMASHVideoSource(dir + "v49r.mp4").assumeFPS(18).trim(1, 0)
v050 = LSMASHVideoSource(dir + "v50r.mp4").assumeFPS(18)
v051 = LSMASHVideoSource(dir + "v51r.mp4").assumeFPS(18)
v052 = LSMASHVideoSource(dir + "v52r.mp4").assumeFPS(18)
v053 = LSMASHVideoSource(dir + "v53r.mp4").assumeFPS(18)
v054 = LSMASHVideoSource(dir + "v54r.mp4").assumeFPS(18)
v055 = LSMASHVideoSource(dir + "v55r.mp4").assumeFPS(18)
v056 = LSMASHVideoSource(dir + "v56r.mp4").assumeFPS(18)
v057 = LSMASHVideoSource(dir + "v57r.mp4").assumeFPS(18)
v058 = LSMASHVideoSource(dir + "v58r.mp4").assumeFPS(18)
#v059 = LSMASHVideoSource(dir + "v59r.mp4").assumeFPS(18)
v060 = LSMASHVideoSource(dir + "v60r.mp4").assumeFPS(18)
v061 = LSMASHVideoSource(dir + "v61r.mp4").assumeFPS(18)
v062 = LSMASHVideoSource(dir + "v62r.mp4").assumeFPS(18)
v063 = LSMASHVideoSource(dir + "v63r.mp4").assumeFPS(18)
v064 = LSMASHVideoSource(dir + "v64r.mp4").assumeFPS(18)

v065 = LSMASHVideoSource(dir + "v65r.mp4").assumeFPS(18)
v066 = LSMASHVideoSource(dir + "v66r.mp4").assumeFPS(18)
v067 = LSMASHVideoSource(dir + "v67r.mp4").assumeFPS(18)
v068 = LSMASHVideoSource(dir + "v68r.mp4").assumeFPS(18)
v069 = LSMASHVideoSource(dir + "v69r.mp4").assumeFPS(18)
v069 = v069.trim(0, v069.frameCount - 3)
v070 = LSMASHVideoSource(dir + "v70r.mp4").assumeFPS(18)
v071 = LSMASHVideoSource(dir + "v71r.mp4").assumeFPS(18)
v072 = LSMASHVideoSource(dir + "v72r.mp4").assumeFPS(18)
v073 = LSMASHVideoSource(dir + "v73r.mp4").assumeFPS(18)
v073 = v073.trim(0, v073.frameCount - 2)
v074 = LSMASHVideoSource(dir + "v74r.mp4").assumeFPS(18)
v075 = LSMASHVideoSource(dir + "v75r.mp4").assumeFPS(18)
v076 = LSMASHVideoSource(dir + "v76r.mp4").assumeFPS(18)
v077 = LSMASHVideoSource(dir + "v77r.mp4").assumeFPS(18)
v078 = LSMASHVideoSource(dir + "v78r.mp4").assumeFPS(18)
v079 = LSMASHVideoSource(dir + "v79r.mp4").assumeFPS(18)
v080 = LSMASHVideoSource(dir + "v80r.mp4").assumeFPS(18)
v081 = LSMASHVideoSource(dir + "v81r.mp4").assumeFPS(18)
v082 = LSMASHVideoSource(dir + "v82r.mp4").assumeFPS(18)
v083 = LSMASHVideoSource(dir + "v83r.mp4").assumeFPS(18)
v084 = LSMASHVideoSource(dir + "v84r.mp4").assumeFPS(18)
v085 = LSMASHVideoSource(dir + "v85r.mp4").assumeFPS(18)
v086 = LSMASHVideoSource(dir + "v86r.mp4").assumeFPS(18)
v087 = LSMASHVideoSource(dir + "v87r.mp4").assumeFPS(18)
v088 = LSMASHVideoSource(dir + "v88r.mp4").assumeFPS(18)
v089 = LSMASHVideoSource(dir + "v89r.mp4").assumeFPS(18)
v090 = LSMASHVideoSource(dir + "v90r.mp4").assumeFPS(18).trim(2, 0)
v091 = LSMASHVideoSource(dir + "v91r.mp4").assumeFPS(18)
v092 = LSMASHVideoSource(dir + "v92r.mp4").assumeFPS(18)
v093 = LSMASHVideoSource(dir + "v93r.mp4").assumeFPS(18)
v094 = LSMASHVideoSource(dir + "v94r.mp4").assumeFPS(18)
v095 = LSMASHVideoSource(dir + "v95r.mp4").assumeFPS(18)
v096 = LSMASHVideoSource(dir + "v96r.mp4").assumeFPS(18)
v097 = LSMASHVideoSource(dir + "v97r.mp4").assumeFPS(18)
v098 = LSMASHVideoSource(dir + "v98r.mp4").assumeFPS(18)
v099 = LSMASHVideoSource(dir + "v99r.mp4").assumeFPS(18)
v100 = LSMASHVideoSource(dir + "v100r.mp4").assumeFPS(18)
v101 = LSMASHVideoSource(dir + "v101r.mp4").assumeFPS(18)
v102 = LSMASHVideoSource(dir + "v102r.mp4").assumeFPS(18)
v103 = LSMASHVideoSource(dir + "v103r.mp4").assumeFPS(18)
v104 = LSMASHVideoSource(dir + "v104r.mp4").assumeFPS(18)
v105 = LSMASHVideoSource(dir + "v105r.mp4").assumeFPS(18)
v106 = LSMASHVideoSource(dir + "v106r.mp4").assumeFPS(18)
v107 = LSMASHVideoSource(dir + "v107r.mp4").assumeFPS(18)
v108 = LSMASHVideoSource(dir + "v108r.mp4").assumeFPS(18)
v109 = LSMASHVideoSource(dir + "v109r.mp4").assumeFPS(18)
v110 = LSMASHVideoSource(dir + "v110r.mp4").assumeFPS(18)
v111 = LSMASHVideoSource(dir + "v111r.mp4").assumeFPS(18)
v112 = LSMASHVideoSource(dir + "v112r.mp4").assumeFPS(18)
v113 = LSMASHVideoSource(dir + "v113r.mp4").assumeFPS(18)
v114 = LSMASHVideoSource(dir + "v114r.mp4").assumeFPS(18)
v115 = LSMASHVideoSource(dir + "v115r.mp4").assumeFPS(18)
v116 = LSMASHVideoSource(dir + "v116r.mp4").assumeFPS(18)
#v117 = LSMASHVideoSource(dir + "v117r.mp4").assumeFPS(18)
v118 = LSMASHVideoSource(dir + "v118r.mp4").assumeFPS(18)
v119 = LSMASHVideoSource(dir + "v119r.mp4").assumeFPS(18)
v120 = LSMASHVideoSource(dir + "v120r.mp4").assumeFPS(18)
v121 = LSMASHVideoSource(dir + "v121r.mp4").assumeFPS(18)
v122 = LSMASHVideoSource(dir + "v122r.mp4").assumeFPS(18)
v123 = LSMASHVideoSource(dir + "v123r.mp4").assumeFPS(18)
v124 = LSMASHVideoSource(dir + "v124r.mp4").assumeFPS(18)
v125 = LSMASHVideoSource(dir + "v125r.mp4").assumeFPS(18)
v126 = LSMASHVideoSource(dir + "v126r.mp4").assumeFPS(18)
v127 = LSMASHVideoSource(dir + "v127r.mp4").assumeFPS(18)
v128 = LSMASHVideoSource(dir + "v128r.mp4").assumeFPS(18)
v129 = LSMASHVideoSource(dir + "v129r.mp4").assumeFPS(18)
v130 = LSMASHVideoSource(dir + "v130r.mp4").assumeFPS(18)
v131 = LSMASHVideoSource(dir + "v131r.mp4").assumeFPS(18)
v131 = v131.trim(0, v131.frameCount - 2)    # last frame cut (user 2027-01-01); v0o 6524 (raw 8695) skipped to match
v132 = LSMASHVideoSource(dir + "v132r.mp4").assumeFPS(18)
v133 = LSMASHVideoSource(dir + "v133r.mp4").assumeFPS(18)
v134 = LSMASHVideoSource(dir + "v134r.mp4").assumeFPS(18)
v135 = LSMASHVideoSource(dir + "v135r.mp4").assumeFPS(18)
v136 = LSMASHVideoSource(dir + "v136r.mp4").assumeFPS(18)
v137 = LSMASHVideoSource(dir + "v137r.mp4").assumeFPS(18)
v138 = LSMASHVideoSource(dir + "v138r.mp4").assumeFPS(18)
v139 = LSMASHVideoSource(dir + "v139r.mp4").assumeFPS(18)
v140 = LSMASHVideoSource(dir + "v140r.mp4").assumeFPS(18)
v141 = LSMASHVideoSource(dir + "v141r.mp4").assumeFPS(18)
v142 = LSMASHVideoSource(dir + "v142r.mp4").assumeFPS(18)
v143 = LSMASHVideoSource(dir + "v143r.mp4").assumeFPS(18)
v144 = LSMASHVideoSource(dir + "v144r.mp4").assumeFPS(18)
v145 = LSMASHVideoSource(dir + "v145r.mp4").assumeFPS(18)
v146 = LSMASHVideoSource(dir + "v146r.mp4").assumeFPS(18)
v147 = LSMASHVideoSource(dir + "v147r.mp4").assumeFPS(18)
v148 = LSMASHVideoSource(dir + "v148r.mp4").assumeFPS(18)
v148 = v148.trim(0, v148.frameCount - 3)
v149 = LSMASHVideoSource(dir + "v149r.mp4").assumeFPS(18)
v150 = LSMASHVideoSource(dir + "v150r.mp4").assumeFPS(18)
v151 = LSMASHVideoSource(dir + "v151r.mp4").assumeFPS(18)
v152 = LSMASHVideoSource(dir + "v152r.mp4").assumeFPS(18)
#v153 = LSMASHVideoSource(dir + "v153r.mp4").assumeFPS(18)
#v154 = LSMASHVideoSource(dir + "v154r.mp4").assumeFPS(18)
#v155 = LSMASHVideoSource(dir + "v155r.mp4").assumeFPS(18)
v156 = LSMASHVideoSource(dir + "v156r.mp4").assumeFPS(18)
v157 = LSMASHVideoSource(dir + "v157r.mp4").assumeFPS(18)
v158 = LSMASHVideoSource(dir + "v158r.mp4").assumeFPS(18)
v159 = LSMASHVideoSource(dir + "v159r.mp4").assumeFPS(18)
v160 = LSMASHVideoSource(dir + "v160r.mp4").assumeFPS(18)

v161 = LSMASHVideoSource(dir + "v161r.mp4").assumeFPS(18)
v161 = v161.trim(0, v161.frameCount - 2)
v162 = LSMASHVideoSource(dir + "v162r.mp4").assumeFPS(18)
v163 = LSMASHVideoSource(dir + "v163r.mp4").assumeFPS(18)
v164 = LSMASHVideoSource(dir + "v164r.mp4").assumeFPS(18)
v165 = LSMASHVideoSource(dir + "v165r.mp4").assumeFPS(18)
v166 = LSMASHVideoSource(dir + "v166r.mp4").assumeFPS(18)
v167 = LSMASHVideoSource(dir + "v167r.mp4").assumeFPS(18)
v168 = LSMASHVideoSource(dir + "v168r.mp4").assumeFPS(18)
v169 = LSMASHVideoSource(dir + "v169r.mp4").assumeFPS(18)
v170 = LSMASHVideoSource(dir + "v170r.mp4").assumeFPS(18)
v171 = LSMASHVideoSource(dir + "v171r.mp4").assumeFPS(18)
v172 = LSMASHVideoSource(dir + "v172r.mp4").assumeFPS(18)
v173 = LSMASHVideoSource(dir + "v173r.mp4").assumeFPS(18)
v174 = LSMASHVideoSource(dir + "v174r.mp4").assumeFPS(18)
v175 = LSMASHVideoSource(dir + "v175r.mp4").assumeFPS(18)
v176 = LSMASHVideoSource(dir + "v176r.mp4").assumeFPS(18)
v177 = LSMASHVideoSource(dir + "v177r.mp4").assumeFPS(18)
v177 = v177.trim(0, v177.frameCount - 2)
v178 = LSMASHVideoSource(dir + "v178r.mp4").assumeFPS(18)
v179 = LSMASHVideoSource(dir + "v179r.mp4").assumeFPS(18)
v180 = LSMASHVideoSource(dir + "v180r.mp4").assumeFPS(18)
v181 = LSMASHVideoSource(dir + "v181r.mp4").assumeFPS(18)
v182 = LSMASHVideoSource(dir + "v182r.mp4").assumeFPS(18)
v183 = LSMASHVideoSource(dir + "v183r.mp4").assumeFPS(18)
v184 = LSMASHVideoSource(dir + "v184r.mp4").assumeFPS(18)
v185 = LSMASHVideoSource(dir + "v185r.mp4").assumeFPS(18)
v186 = LSMASHVideoSource(dir + "v186r.mp4").assumeFPS(18)
v187 = LSMASHVideoSource(dir + "v187r.mp4").assumeFPS(18)
v188 = LSMASHVideoSource(dir + "v188r.mp4").assumeFPS(18)
v189 = LSMASHVideoSource(dir + "v189r.mp4").assumeFPS(18)
v190 = LSMASHVideoSource(dir + "v190r.mp4").assumeFPS(18)
v191 = LSMASHVideoSource(dir + "v191r.mp4").assumeFPS(18)
v192 = LSMASHVideoSource(dir + "v192r.mp4").assumeFPS(18)

v193 = LSMASHVideoSource(dir + "v193r.mp4").assumeFPS(18)
v194 = LSMASHVideoSource(dir + "v194r.mp4").assumeFPS(18)
v195 = LSMASHVideoSource(dir + "v195r.mp4").assumeFPS(18)
v195 = v195.trim(0, v195.frameCount - 2)
v196 = LSMASHVideoSource(dir + "v196r.mp4").assumeFPS(18)
v197 = LSMASHVideoSource(dir + "v197r.mp4").assumeFPS(18)
v198 = LSMASHVideoSource(dir + "v198r.mp4").assumeFPS(18)
v199 = LSMASHVideoSource(dir + "v199r.mp4").assumeFPS(18)
v199 = v199.trim(0, v199.frameCount - 2)
v200 = LSMASHVideoSource(dir + "v200r.mp4").assumeFPS(18)
v201 = LSMASHVideoSource(dir + "v201r.mp4").assumeFPS(18)
v202 = LSMASHVideoSource(dir + "v202r.mp4").assumeFPS(18)
v203 = LSMASHVideoSource(dir + "v203r.mp4").assumeFPS(18)
v204 = LSMASHVideoSource(dir + "v204r.mp4").assumeFPS(18)
v205 = LSMASHVideoSource(dir + "v205r.mp4").assumeFPS(18)
v206 = LSMASHVideoSource(dir + "v206r.mp4").assumeFPS(18)
v207 = LSMASHVideoSource(dir + "v207r.mp4").assumeFPS(18)
v207 = v207.trim(0, v207.frameCount - 2)
v208 = LSMASHVideoSource(dir + "v208r.mp4").assumeFPS(18)
v209 = LSMASHVideoSource(dir + "v209r.mp4").assumeFPS(18)
v210 = LSMASHVideoSource(dir + "v210r.mp4").assumeFPS(18)
v211 = LSMASHVideoSource(dir + "v211r.mp4").assumeFPS(18)
v212 = LSMASHVideoSource(dir + "v212r.mp4").assumeFPS(18)
v213 = LSMASHVideoSource(dir + "v213r.mp4").assumeFPS(18)
v214 = LSMASHVideoSource(dir + "v214r.mp4").assumeFPS(18)
v215 = LSMASHVideoSource(dir + "v215r.mp4").assumeFPS(18)
v216 = LSMASHVideoSource(dir + "v216r.mp4").assumeFPS(18)
v217 = LSMASHVideoSource(dir + "v217r.mp4").assumeFPS(18)
v218 = LSMASHVideoSource(dir + "v218r.mp4").assumeFPS(18)
v219 = LSMASHVideoSource(dir + "v219r.mp4").assumeFPS(18)
v220 = LSMASHVideoSource(dir + "v220r.mp4").assumeFPS(18)
v221 = LSMASHVideoSource(dir + "v221r.mp4").assumeFPS(18)
v222 = LSMASHVideoSource(dir + "v222r.mp4").assumeFPS(18)
v223 = LSMASHVideoSource(dir + "v223r.mp4").assumeFPS(18)
v224 = LSMASHVideoSource(dir + "v224r.mp4").assumeFPS(18)

v225 = LSMASHVideoSource(dir + "v225r.mp4").assumeFPS(18)
v226 = LSMASHVideoSource(dir + "v226r.mp4").assumeFPS(18)
v227 = LSMASHVideoSource(dir + "v227r.mp4").assumeFPS(18)
v228 = LSMASHVideoSource(dir + "v228r.mp4").assumeFPS(18)
v229 = LSMASHVideoSource(dir + "v229r.mp4").assumeFPS(18)
v230 = LSMASHVideoSource(dir + "v230r.mp4").assumeFPS(18)
v231 = LSMASHVideoSource(dir + "v231r.mp4").assumeFPS(18)
v231 = v231.trim(0, v231.frameCount - 2)
v232 = LSMASHVideoSource(dir + "v232r.mp4").assumeFPS(18)
v233 = LSMASHVideoSource(dir + "v233r.mp4").assumeFPS(18)
v234 = LSMASHVideoSource(dir + "v234r.mp4").assumeFPS(18)
v235 = LSMASHVideoSource(dir + "v235r.mp4").assumeFPS(18).trim(1, 0)
v236 = LSMASHVideoSource(dir + "v236r.mp4").assumeFPS(18)
v236 = v236.trim(0, v236.frameCount - 2)
v237 = LSMASHVideoSource(dir + "v237r.mp4").assumeFPS(18)
v238 = LSMASHVideoSource(dir + "v238r.mp4").assumeFPS(18)
v239 = LSMASHVideoSource(dir + "v239r.mp4").assumeFPS(18).trim(1, 0)
v240 = LSMASHVideoSource(dir + "v240r.mp4").assumeFPS(18)
v241 = LSMASHVideoSource(dir + "v241r.mp4").assumeFPS(18)
v242 = LSMASHVideoSource(dir + "v242r.mp4").assumeFPS(18)
v243 = LSMASHVideoSource(dir + "v243r.mp4").assumeFPS(18)
v244 = LSMASHVideoSource(dir + "v244r.mp4").assumeFPS(18)
v245 = LSMASHVideoSource(dir + "v245r.mp4").assumeFPS(18)
v246 = LSMASHVideoSource(dir + "v246r.mp4").assumeFPS(18)
v247 = LSMASHVideoSource(dir + "v247r.mp4").assumeFPS(18)
v248 = LSMASHVideoSource(dir + "v248r.mp4").assumeFPS(18)
v249 = LSMASHVideoSource(dir + "v249r.mp4").assumeFPS(18)
v250 = LSMASHVideoSource(dir + "v250r.mp4").assumeFPS(18)
v251 = LSMASHVideoSource(dir + "v251r.mp4").assumeFPS(18)
v251 = v251.trim(0, v251.frameCount - 2)
v252 = LSMASHVideoSource(dir + "v252r.mp4").assumeFPS(18)
v253 = LSMASHVideoSource(dir + "v253r.mp4").assumeFPS(18)
v254 = LSMASHVideoSource(dir + "v254r.mp4").assumeFPS(18)
v254 = v254.trim(0, v254.frameCount - 3)
v255 = LSMASHVideoSource(dir + "v255r.mp4").assumeFPS(18)
v256 = LSMASHVideoSource(dir + "v256r.mp4").assumeFPS(18)

v257 = LSMASHVideoSource(dir + "v257r.mp4").assumeFPS(18)
v258 = LSMASHVideoSource(dir + "v258r.mp4").assumeFPS(18)
v259 = LSMASHVideoSource(dir + "v259r.mp4").assumeFPS(18)
v259 = v259.trim(1, v259.frameCount - 2)
v260 = LSMASHVideoSource(dir + "v260r.mp4").assumeFPS(18)
v261 = LSMASHVideoSource(dir + "v261r.mp4").assumeFPS(18)
v262 = LSMASHVideoSource(dir + "v262r.mp4").assumeFPS(18)
v263 = LSMASHVideoSource(dir + "v263r.mp4").assumeFPS(18).trim(1, 0)
v264 = LSMASHVideoSource(dir + "v264r.mp4").assumeFPS(18)
v264 = v264.trim(0, v264.frameCount - 2)
v265 = LSMASHVideoSource(dir + "v265r.mp4").assumeFPS(18)
v265 = v265.trim(4, v265.frameCount - 2)
v266 = LSMASHVideoSource(dir + "v266r.mp4").assumeFPS(18)
v267 = LSMASHVideoSource(dir + "v267r.mp4").assumeFPS(18)
v268 = LSMASHVideoSource(dir + "v268r.mp4").assumeFPS(18)
v269 = LSMASHVideoSource(dir + "v269r.mp4").assumeFPS(18)
v269 = v269.trim(0, v269.frameCount - 2)
v270 = LSMASHVideoSource(dir + "v270r.mp4").assumeFPS(18).trim(1, 0)
v271 = LSMASHVideoSource(dir + "v271r.mp4").assumeFPS(18)
v272 = LSMASHVideoSource(dir + "v272r.mp4").assumeFPS(18)
v273 = LSMASHVideoSource(dir + "v273r.mp4").assumeFPS(18)
v273 = v273.trim(0, v273.frameCount - 2)
v274 = LSMASHVideoSource(dir + "v274r.mp4").assumeFPS(18)
v275 = LSMASHVideoSource(dir + "v275r.mp4").assumeFPS(18)
v276 = LSMASHVideoSource(dir + "v276r.mp4").assumeFPS(18).trim(1, 0)
v277 = LSMASHVideoSource(dir + "v277r.mp4").assumeFPS(18)
v278 = LSMASHVideoSource(dir + "v278r.mp4").assumeFPS(18)
v279 = LSMASHVideoSource(dir + "v279r.mp4").assumeFPS(18)
v279 = v279.trim(1, v279.frameCount - 2)
v280 = LSMASHVideoSource(dir + "v280r.mp4").assumeFPS(18)
v280 = v280.trim(6, v280.frameCount - 2)
v281 = LSMASHVideoSource(dir + "v281r.mp4").assumeFPS(18)
v282 = LSMASHVideoSource(dir + "v282r.mp4").assumeFPS(18)
v283 = LSMASHVideoSource(dir + "v283r.mp4").assumeFPS(18)
v284 = LSMASHVideoSource(dir + "v284r.mp4").assumeFPS(18).trim(1, 0)
v285 = LSMASHVideoSource(dir + "v285r.mp4").assumeFPS(18)
v286 = LSMASHVideoSource(dir + "v286r.mp4").assumeFPS(18)
v287 = LSMASHVideoSource(dir + "v287r.mp4").assumeFPS(18)
v288 = LSMASHVideoSource(dir + "v288r.mp4").assumeFPS(18)
v288 = v288.trim(4, v288.frameCount - 2)

v289 = LSMASHVideoSource(dir + "v289r.mp4").assumeFPS(18)
v290 = LSMASHVideoSource(dir + "v290r.mp4").assumeFPS(18)
v291 = LSMASHVideoSource(dir + "v291r.mp4").assumeFPS(18).trim(2, 0)
v292 = LSMASHVideoSource(dir + "v292r.mp4").assumeFPS(18)
v292 = v292.trim(2, v292.frameCount - 2)
v293 = LSMASHVideoSource(dir + "v293r.mp4").assumeFPS(18)
v293 = v293.trim(1, v293.frameCount - 2)
v294 = LSMASHVideoSource(dir + "v294r.mp4").assumeFPS(18)
v295 = LSMASHVideoSource(dir + "v295r.mp4").assumeFPS(18)
v295 = v295.trim(0, v295.frameCount - 2)
v296 = LSMASHVideoSource(dir + "v296r.mp4").assumeFPS(18).trim(1, 0)
v297 = LSMASHVideoSource(dir + "v297r.mp4").assumeFPS(18)
v298 = LSMASHVideoSource(dir + "v298r.mp4").assumeFPS(18)
v298 = v298.trim(0, v298.frameCount - 2)
v299 = LSMASHVideoSource(dir + "v299r.mp4").assumeFPS(18)
v300 = LSMASHVideoSource(dir + "v300r.mp4").assumeFPS(18).trim(1, 0)
v301 = LSMASHVideoSource(dir + "v301r.mp4").assumeFPS(18).trim(1, 0)
v302 = LSMASHVideoSource(dir + "v302r.mp4").assumeFPS(18)
v303 = LSMASHVideoSource(dir + "v303r.mp4").assumeFPS(18)
v304 = LSMASHVideoSource(dir + "v304r.mp4").assumeFPS(18).trim(1, 0)
v305 = LSMASHVideoSource(dir + "v305r.mp4").assumeFPS(18)
v305 = v305.trim(0, v305.frameCount - 2)
v306 = LSMASHVideoSource(dir + "v306r.mp4").assumeFPS(18).trim(1, 0)
v307 = LSMASHVideoSource(dir + "v307r.mp4").assumeFPS(18).trim(2, 0)
v308 = LSMASHVideoSource(dir + "v308r.mp4").assumeFPS(18)
v309 = LSMASHVideoSource(dir + "v309r.mp4").assumeFPS(18)
v309 = v309.trim(0, v309.frameCount - 2)
v310 = LSMASHVideoSource(dir + "v310r.mp4").assumeFPS(18).trim(1, 0)
v311 = LSMASHVideoSource(dir + "v311r.mp4").assumeFPS(18)
v312 = LSMASHVideoSource(dir + "v312r.mp4").assumeFPS(18)
v313 = LSMASHVideoSource(dir + "v313r.mp4").assumeFPS(18)
v313 = v313.trim(0, v313.frameCount - 2)
v314 = LSMASHVideoSource(dir + "v314r.mp4").assumeFPS(18).trim(1, 0)
v315 = LSMASHVideoSource(dir + "v315r.mp4").assumeFPS(18)
#v316 = LSMASHVideoSource(dir + "v316r.mp4").assumeFPS(18)
v317 = LSMASHVideoSource(dir + "v317r.mp4").assumeFPS(18).trim(1, 0)
v318 = LSMASHVideoSource(dir + "v318r.mp4").assumeFPS(18)
v319 = LSMASHVideoSource(dir + "v319r.mp4").assumeFPS(18)
v319 = v319.trim(0, v319.frameCount - 2)
v320 = LSMASHVideoSource(dir + "v320r.mp4").assumeFPS(18)
v320 = v320.trim(1, v320.frameCount - 3)

v321 = LSMASHVideoSource(dir + "v321r.mp4").assumeFPS(18)
v321 = v321.trim(0, v321.frameCount - 2)
v322 = LSMASHVideoSource(dir + "v322r.mp4").assumeFPS(18)
v323 = LSMASHVideoSource(dir + "v323r.mp4").assumeFPS(18).trim(2, 0)
v324 = LSMASHVideoSource(dir + "v324r.mp4").assumeFPS(18)
#v325 = LSMASHVideoSource(dir + "v325r.mp4").assumeFPS(18)
v326 = LSMASHVideoSource(dir + "v326r.mp4").assumeFPS(18).trim(3, 0)
v327 = LSMASHVideoSource(dir + "v327r.mp4").assumeFPS(18)
v328 = LSMASHVideoSource(dir + "v328r.mp4").assumeFPS(18).trim(1, 0)
v329 = LSMASHVideoSource(dir + "v329r.mp4").assumeFPS(18)
v330 = LSMASHVideoSource(dir + "v330r.mp4").assumeFPS(18).trim(2, 0)
v331 = LSMASHVideoSource(dir + "v331r.mp4").assumeFPS(18)
v332 = LSMASHVideoSource(dir + "v332r.mp4").assumeFPS(18)
v332 = v332.trim(0, v332.frameCount - 2)
v333 = LSMASHVideoSource(dir + "v333r.mp4").assumeFPS(18).trim(2, 0)
v334 = LSMASHVideoSource(dir + "v334r.mp4").assumeFPS(18)
v335 = LSMASHVideoSource(dir + "v335r.mp4").assumeFPS(18)
v336 = LSMASHVideoSource(dir + "v336r.mp4").assumeFPS(18).trim(1, 0)
v337 = LSMASHVideoSource(dir + "v337r.mp4").assumeFPS(18)
v338 = LSMASHVideoSource(dir + "v338r.mp4").assumeFPS(18)
v339 = LSMASHVideoSource(dir + "v339r.mp4").assumeFPS(18)
v340 = LSMASHVideoSource(dir + "v340r.mp4").assumeFPS(18)
v341 = LSMASHVideoSource(dir + "v341r.mp4").assumeFPS(18)
v342 = LSMASHVideoSource(dir + "v342r.mp4").assumeFPS(18)
v342 = v342.trim(0, v342.frameCount - 2)
v343 = LSMASHVideoSource(dir + "v343r.mp4").assumeFPS(18)
v343 = v343.trim(0, v343.frameCount - 2)
v344 = LSMASHVideoSource(dir + "v344r.mp4").assumeFPS(18)
v345 = LSMASHVideoSource(dir + "v345r.mp4").assumeFPS(18)
v346 = LSMASHVideoSource(dir + "v346r.mp4").assumeFPS(18)
v347 = LSMASHVideoSource(dir + "v347r.mp4").assumeFPS(18)
v347 = v347.trim(0, v347.frameCount - 2)
v348 = LSMASHVideoSource(dir + "v348r.mp4").assumeFPS(18)
v349 = LSMASHVideoSource(dir + "v349r.mp4").assumeFPS(18)
v350 = LSMASHVideoSource(dir + "v350r.mp4").assumeFPS(18)
v351 = LSMASHVideoSource(dir + "v351r.mp4").assumeFPS(18).trim(1, 0)
v352 = LSMASHVideoSource(dir + "v352r.mp4").assumeFPS(18)

v353 = LSMASHVideoSource(dir + "v353r.mp4").assumeFPS(18)
v353 = v353.trim(0, v353.frameCount - 3)
v354 = LSMASHVideoSource(dir + "v354r.mp4").assumeFPS(18).trim(1, 0)
v355 = LSMASHVideoSource(dir + "v355r.mp4").assumeFPS(18)
v356 = LSMASHVideoSource(dir + "v356r.mp4").assumeFPS(18)
v357 = LSMASHVideoSource(dir + "v357r.mp4").assumeFPS(18)
v358 = LSMASHVideoSource(dir + "v358r.mp4").assumeFPS(18)
v359 = LSMASHVideoSource(dir + "v359r.mp4").assumeFPS(18)
v360 = LSMASHVideoSource(dir + "v360r.mp4").assumeFPS(18).trim(1, 0)
v361 = LSMASHVideoSource(dir + "v361r.mp4").assumeFPS(18)
v362 = LSMASHVideoSource(dir + "v362r.mp4").assumeFPS(18)
v363 = LSMASHVideoSource(dir + "v363r.mp4").assumeFPS(18).trim(1, 0)
v364 = LSMASHVideoSource(dir + "v364r.mp4").assumeFPS(18)
v365 = LSMASHVideoSource(dir + "v365r.mp4").assumeFPS(18)
v366 = LSMASHVideoSource(dir + "v366r.mp4").assumeFPS(18)
v367 = LSMASHVideoSource(dir + "v367r.mp4").assumeFPS(18)
v368 = LSMASHVideoSource(dir + "v368r.mp4").assumeFPS(18)
v369 = LSMASHVideoSource(dir + "v369r.mp4").assumeFPS(18)
v369 = v369.trim(0, v369.frameCount - 2)
v370 = LSMASHVideoSource(dir + "v370r.mp4").assumeFPS(18)
v371 = LSMASHVideoSource(dir + "v371r.mp4").assumeFPS(18)
v372 = LSMASHVideoSource(dir + "v372r.mp4").assumeFPS(18)
v372 = v372.trim(1, v372.frameCount - 2)
v373 = LSMASHVideoSource(dir + "v373r.mp4").assumeFPS(18).trim(1, 0)
v374 = LSMASHVideoSource(dir + "v374r.mp4").assumeFPS(18)
v374 = v374.trim(0, v374.frameCount - 2)
v375 = LSMASHVideoSource(dir + "v375r.mp4").assumeFPS(18)
v376 = LSMASHVideoSource(dir + "v376r.mp4").assumeFPS(18)
v377 = LSMASHVideoSource(dir + "v377r.mp4").assumeFPS(18)
v378 = LSMASHVideoSource(dir + "v378r.mp4").assumeFPS(18)
v379 = LSMASHVideoSource(dir + "v379r.mp4").assumeFPS(18)
v380 = LSMASHVideoSource(dir + "v380r.mp4").assumeFPS(18)
v381 = LSMASHVideoSource(dir + "v381r.mp4").assumeFPS(18)
v382 = LSMASHVideoSource(dir + "v382r.mp4").assumeFPS(18)
v383 = LSMASHVideoSource(dir + "v383r.mp4").assumeFPS(18).trim(3, 0)
v384 = LSMASHVideoSource(dir + "v384r.mp4").assumeFPS(18)
*/

v385 = LSMASHVideoSource(dir + "v385r.mp4").assumeFPS(18)
v386 = LSMASHVideoSource(dir + "v386r.mp4").assumeFPS(18)
v387 = LSMASHVideoSource(dir + "v387r.mp4").assumeFPS(18)
v388 = LSMASHVideoSource(dir + "v388r.mp4").assumeFPS(18)
v388 = v388.trim(0, v388.frameCount - 2)
v389 = LSMASHVideoSource(dir + "v389r.mp4").assumeFPS(18).trim(1, 0)
v390 = LSMASHVideoSource(dir + "v390r.mp4").assumeFPS(18)
v391 = LSMASHVideoSource(dir + "v391r.mp4").assumeFPS(18)
v392 = LSMASHVideoSource(dir + "v392r.mp4").assumeFPS(18)
v393 = LSMASHVideoSource(dir + "v393r.mp4").assumeFPS(18)
v394 = LSMASHVideoSource(dir + "v394r.mp4").assumeFPS(18)
v395 = LSMASHVideoSource(dir + "v395r.mp4").assumeFPS(18)
v396 = LSMASHVideoSource(dir + "v396r.mp4").assumeFPS(18)
v397 = LSMASHVideoSource(dir + "v397r.mp4").assumeFPS(18)
v398 = LSMASHVideoSource(dir + "v398r.mp4").assumeFPS(18).trim(1, 0)
v399 = LSMASHVideoSource(dir + "v399r.mp4").assumeFPS(18)
v400 = LSMASHVideoSource(dir + "v400r.mp4").assumeFPS(18)
v401 = LSMASHVideoSource(dir + "v401r.mp4").assumeFPS(18)
v402 = LSMASHVideoSource(dir + "v402r.mp4").assumeFPS(18).trim(1, 0)
v403 = LSMASHVideoSource(dir + "v403r.mp4").assumeFPS(18).trim(1, 0)
v404 = LSMASHVideoSource(dir + "v404r.mp4").assumeFPS(18)
v405 = LSMASHVideoSource(dir + "v405r.mp4").assumeFPS(18)
v406 = LSMASHVideoSource(dir + "v406r.mp4").assumeFPS(18)
v406 = v406.trim(0, v406.frameCount - 2)
v407 = LSMASHVideoSource(dir + "v407r.mp4").assumeFPS(18)
v408 = LSMASHVideoSource(dir + "v408r.mp4").assumeFPS(18)
v409 = LSMASHVideoSource(dir + "v409r.mp4").assumeFPS(18)
v410 = LSMASHVideoSource(dir + "v410r.mp4").assumeFPS(18)
v410 = v410.trim(0, v410.frameCount - 2)    # last frame: damaged scan frame (splice, half-ghost after the dust filter)
v411 = LSMASHVideoSource(dir + "v411r.mp4").assumeFPS(18)

#return v138
#+79000550430
#v1 = v001 + v002 + v003 + v004 + v005 + v006 + v007 + v008 + v009 + v010 + v011 + v012 + v013 + v014 + v015 + v016 +\
#     v017 + v018 + v019 + v020 + v021 + v022 + v023 + v024 + v025 + v026 + v027 + v028 + v029 + v030 + v031 + v032 #+\
#v1 = v033 + v034 + v035 + v036 + v037 + v038 + v039 + v040 + v041 + v042 + v043 + v044 + v045 + v046 + v047 + v048 +\
#     v049 + v050 + v051 + v052 + v053 + v054 + v055 + v056 + v057 + v058/*+ v059*/+ v060 + v061 + v062 + v063 + v064
#v1 = v065 + v066 + v067 + v068 + v069 + v070 + v071 + v072 + v073 + v074 + v075 + v076 + v077 + v078 + v079 + v080 +\
#     v081 + v082 + v083 + v084 + v085 + v086 + v087 + v088 + v089 + v090 + v091 + v092 + v093 + v094 + v095 + v096
#v1 = v097 + v098 + v099 + v100 + v101 + v102 + v103 + v104 + v105 + v106 + v107 + v108 + v109 + v110 + v111 + v112 +\
#     v113 + v114 + v115 + v116/*+ v117*/+ v118 + v119 + v120 + v121 + v122 + v123 + v124 + v125 + v126 + v127 + v128
#v1 = v129 + v130 + v131 + v132 + v133 + v134 + v135 + v136 + v137 + v138 + v139 + v140 + v141 + v142 + v143 + v144 +\
#     v145 + v146 + v147 + v148 + v149 + v150 + v151 + v152/*+ v153 + v154 + v155*/+ v156 + v157 + v158 + v159 + v160
#v1 = v161 + v162 + v163 + v164 + v165 + v166 + v167 + v168 + v169 + v170 + v171 + v172 + v173 + v174 + v175 + v176 +\
#     v177 + v178 + v179 + v180 + v181 + v182 + v183 + v184 + v185 + v186 + v187 + v188 + v189 + v190 + v191 + v192
#v1 = v193 + v194 + v195 + v196 + v197 + v198 + v199 + v200 + v201 + v202 + v203 + v204 + v205 + v206 + v207 + v208 +\
#     v209 + v210 + v211 + v212 + v213 + v214 + v215 + v216 + v217 + v218 + v219 + v220 + v221 + v222 + v223 + v224
#v1 = v225 + v226 + v227 + v228 + v229 + v230 + v231 + v232 + v233 + v234 + v235 + v236 + v237 + v238 + v239 + v240 +\
#     v241 + v242 + v243 + v244 + v245 + v246 + v247 + v248 + v249 + v250 + v251 + v252 + v253 + v254 + v255 + v256
#v1 = v257 + v258 + v259 + v260 + v261 + v262 + v263 + v264 + v265 + v266 + v267 + v268 + v269 + v270 + v271 + v272 +\
#     v273 + v274 + v275 + v276 + v277 + v278 + v279 + v280 + v281 + v282 + v283 + v284 + v285 + v286 + v287 + v288
#v1 = v289 + v290 + v291 + v292 + v293 + v294 + v295 + v296 + v297 + v298 + v299 + v300 + v301 + v302 + v303 + v304 +\
#     v305 + v306 + v307 + v308 + v309 + v310 + v311 + v312 + v313 + v314 + v315/*+ v316*/+ v317 + v318 + v319 + v320
#v1 = v321 + v322 + v323 + v324/*+ v325*/+ v326 + v327 + v328 + v329 + v330 + v331 + v332 + v333 + v334 + v335 + v336 +\
#     v337 + v338 + v339 + v340 + v341 + v342 + v343 + v344 + v345 + v346 + v347 + v348 + v349 + v350 + v351 + v352
#v1 = v353 + v354 + v355 + v356 + v357 + v358 + v359 + v360 + v361 + v362 + v363 + v364 + v365 + v366 + v367 + v368 +\
#     v369 + v370 + v371 + v372 + v373 + v374 + v375 + v376 + v377 + v378 + v379 + v380 + v381 + v382 + v383 + v384
v1 =  v385 + v386 + v387 + v388 + v389 + v390 + v391 + v392 + v393 + v394 + v395 + v396 + v397 + v398 + v399 + v400 +\
      v401 + v402 + v403 + v404 + v405 + v406 + v407 + v408 + v409 + v410 + v411

#return v0
return v0.interleave(v1.ConvertToYV12())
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
function FR_MVT(clip c, string "preset_p", string "output_p", int "blksize_p", int "fps")
{
    c = c.assumeFPS(18)
#return c
    preset_p = Default(preset_p, "Slow")
    output_p = Default(output_p, "Flow")
    blksize_p = Default(blksize_p, 12)
    fps = Default(fps, 60)
    c = c.FrameRateConverter(Output=output_p, Preset=preset_p, NewNum=fps, NewDen=1, blksize=blksize_p)#, Dct=1, DctRe=1)#, stp=false)
    c = c.ConvertToYV12()    # as FR_RIFE: the clips are spliced, and sharp output is YV24 (from 001-032 on)
    return c.assumeFPS(fps)
}

function FR_RIFE(clip c, int "fps", int "model")
{
    model = Default(model, 12)
    fps = Default(fps, 60)

    last = c.frameCount - 1

fps_in = 18

#    rem = last - last/3*3
#    rem = rem == 0 ? 0 : 3 - rem
    num = ContinuedNumerator(fps, fps_in)
    den = ContinuedDenominator(fps, fps_in)
    rem = (den - last % den) % den

    c = c.loop(rem + 1, last, last)
    c = c.assumeFPS(18)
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

function FR(clip c, int "model")
{
#return c.assumeFPS(18)
    model = Default(model, 69)
    r = c.FR_RIFE(model = model)
    return r

#    return r.trim(0, r.frameCount - 4)
#    return r.trim(0, r.frameCount - 4) +\
#           c.FR_MVT.trim(r.frameCount - 1, -1)
}
#return v006.FR_MVT()#(model=48)
#return v002.FR(model=69).interleave(v002.FR(model=58)).prefetch
v001_032 =        v001.FR + v002.FR + v003.FR + v004.FR + v005.FR + v006.FR_MVT + v007.FR + v008.FR + v009.FR +\
        v010.FR + v011.FR + v012.FR + v013.FR + v014.FR + v015.FR + v016.FR + v017.FR + v018.FR + v019.FR +\
        v020.FR + v021.FR + v022.FR + v023.FR + v024.FR + v025.FR + v026.FR + v027.FR + v028.FR + v029.FR +\
        v030.FR + v031.FR + v032.FR
v0org = v0org.trim(3, 0)
return /*v001_032*/v001.FR.interleave(v0org.changeFPS(60)).prefetch
/*
v033_064 =                            v033.FR + v034.FR + v035.FR + v036.FR + v037.FR + v038.FR + v039.FR +\
        v040.FR + v041.FR + v042.FR + v043.FR + v044.FR + v045.FR + v046.FR + v047.FR + v048.FR + v049.FR +\
        v050.FR + v051.FR + v052.FR + v053.FR + v054.FR + v055.FR + v056.FR + v057.FR + v058.FR + v059.FR +\
        v060.FR + v061.FR + v062.FR + v063.FR + v064.FR

v065_096 =                                                v065.FR + v066.FR + v067.FR + v068.FR + v069.FR +\
        v070.FR + v071.FR + v072.FR + v073.FR + v074.FR + v075.FR + v076.FR + v077.FR + v078.FR + v079.FR +\
        v080.FR + v081.FR + v082.FR + v083.FR + v084.FR + v085.FR + v086.FR + v087.FR + v088.FR + v089.FR +\
        v090.FR + v091.FR + v092.FR + v093.FR + v094.FR + v095.FR + v096.FR
v097_128 =                                                                    v097.FR + v098.FR + v099.FR +\
        v100.FR + v101.FR + v102.FR + v103.FR + v104.FR + v105.FR + v106.FR + v107.FR + v108.FR + v109.FR +\
        v110.FR + v111.FR + v112.FR + v113.FR + v114.FR + v115.FR + v116.FR + v117.FR + v118.FR + v119.FR +\
        v120.FR + v121.FR + v122.FR + v123.FR + v124.FR + v125.FR + v126.FR + v127.FR + v128.FR

v129_160 =                                                                                        v129.FR +\
        v130.FR + v131.FR + v132.FR + v133.FR + v134.FR + v135.FR + v136.FR + v137.FR + v138.FR + v139.FR +\
        v140.FR + v141.FR + v142.FR + v143.FR + v144.FR + v145.FR + v146.FR + v147.FR + v148.FR + v149.FR +\
        v150.FR + v151.FR + v152.FR + v153.FR + v154.FR + v155.FR + v156.FR + v157.FR + v158.FR + v159.FR +\
        v160.FR

v161_192 =        v161.FR + v162.FR + v163.FR + v164.FR + v165.FR + v166.FR + v167.FR + v168.FR + v169.FR +\
         v170.FR #+ v171.FR + v172.FR + v173.FR + v174.FR + v175.FR + v176.FR + v177.FR + v178.FR + v179.FR +\
#        v180.FR + v181.FR + v182.FR + v183.FR + v184.FR + v185.FR + v186.FR + v187.FR + v188.FR + v189.FR +\
#        v190.FR + v191.FR + v192.FR
*/
last = v001_032# + v033_064 + v065_096 + v097_128 + v129_160 + v161_192 + v193_195

va = BlankClip(last, audio_rate = 48000, channels = 2).killVideo
last = last.audioDub(va)

return last
prefetch(2)
