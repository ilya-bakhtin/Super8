# A/B comparison of one section with the 2019 720p render: v0 (left, the 2019 render; its frame numbers in the info
# block) and v1 (right, the new clips). c8_section selects the 720p block, the section's list of 720p frames, the
# section's clips (clips.avs, shared with the final film) and its v1 line. The final film: final.avs, render-final.bat.
global c8_section = "385-411"

# mvtools (FrameRateConverter, FR_MVT): fixed avstp thread count = the same frames on every machine; see common.avs
# (this script does not import common.avs)
avstp_threads = BlankClip(length = 1).avstp_set_threads(6)

dir = "\\seiki5\n\Media\video\Super8\wrk\1977-1979\"

v001 = LSMASHVideoSource(dir + "v1r.mp4", threads = 1).assumeFPS(18)    # every section: the common width, donor frames at the 720p start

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

# 720p blocks: the 2019 render (24 fps) back to each 2019 scene's own rate (NewNum = the 2019 assumefps); only the
# block(s) of c8_section are built
v0raw = v0
c8_inA = FindStr("001-032 033-064 065-096 097-128 129-160 161-192", c8_section) > 0
c8_inB = FindStr("193-224 225-256", c8_section) > 0
c8_inC = FindStr("225-256 257-288 289-320", c8_section) > 0
c8_inD = FindStr("321-352 353-384", c8_section) > 0
c8_inE = c8_section == "385-411"
Assert(c8_inA || c8_inB || c8_inC || c8_inD || c8_inE, "c8_section: no such section: " + c8_section)
if (c8_inA) {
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
}
if (c8_inB) {
v0 = v0raw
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
}
if (c8_inC) {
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
/*   v0.trim(22192, 22282).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
/*   v0.trim(22283, 22370).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
/*   v0.trim(22371, 22394).assumeFps(24).convertToYV12.FrameRateConverter(Output="Flow", Preset="Slow", NewNum=12, NewDen=1, blksize=16).assumeFPS(18) +*/\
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
v0 = c8_inB ? vB + v0.trim(12016, 0) : v0    # 225-256 runs across blocks B and C: B (vB, 12016 frames with its pad) + C
}
if (c8_inD) {
v0 = v0raw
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
}
if (c8_inE) {
v0 = v0raw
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
}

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
#v001 - v032
if (c8_section == "001-032") {
v0 = v0o.trim(0, 255) + v0o.trim(255, 317) + v0o.trim(317, 338) + v0o.trim(338, 402) + v0o.trim(402, 683) + v0o.trim(683, 995) +\
     v0o.trim(995, 1237) + v0o.trim(1237, 1386) + v0o.trim(1386, 1471) + v0o.trim(1471, 1683) + v0o.trim(1683, 1795) +\
     v0o.trim(1795, 2014) + v0o.trim(2014, 2159) + v0o.trim(2159, 2277) + v0o.trim(2277, 2312) + v0o.trim(2312, 2367) +\
     v0o.trim(2367, 0)
}
# here will be trim(2367, 2532)
# start from v033
# v55 has 27 frames since 2026-12-21 (the 2025 render had 28, frame 19 twice): v0o 3330 no longer shown twice
# v48 has 53 frames since 2026-12-21: the master now ends it before the torn splice (3162), which this script used to cut
# (v048 below); v0o 3149 has no counterpart at the start of v49 and is skipped (user, 2027-01-01). Without it the 720p
# side reached the v52 / v53 cut one frame early (in 2025 the 3149 frame made up for that): v0o 3280 is shown twice
if (c8_section == "033-064") {
v0 = v0o.trim(2368, 2532) + v0o.trim(2532, 2627) + v0o.trim(2627, 2739) + v0o.trim(2739, 2767) + v0o.trim(2767, 2835) +\
     v0o.trim(2835, 2926) + v0o.trim(2926, 2951) + v0o.trim(2951, 3095) + v0o.trim(3095, 3148) + v0o.trim(3150, 3280) + v0o.trim(3280, 3296) + v0o.trim(3296, 3304) +\
     v0o.trim(3304, 3329) + v0o.trim(3330, 3368) + v0o.trim(3368, 3510) + v0o.trim(3513, 3528) + v0o.trim(3528, 3846) +\
     v0o.trim(3846, 0)
}
# here will be trim(3846, 4182)

# start from 4173
if (c8_section == "065-096") {
v0 = v0o.trim(4173, 4182) + v0o.trim(4182, 4200) + v0o.trim(4200, 4331) + v0o.trim(4331, 4722) + v0o.trim(4722, 4755) +\
     v0o.trim(4755, 4821) + v0o.trim(4821, 4847) + v0o.trim(4847, 4865) + v0o.trim(4865, 4895) + v0o.trim(4895, 4914) +\
     v0o.trim(4914, 4971) + v0o.trim(4971, 5031) + v0o.trim(5031, 5054) + v0o.trim(5054, 5073) + v0o.trim(5073, 0)
}
# at the end will be trim(5073, 5096)

# start from 5074
if (c8_section == "097-128") {
v0 = v0o.trim(5074, 5096) + v0o.trim(5096, 5303) + v0o.trim(5303, 5345) + v0o.trim(5345, 5409) + v0o.trim(5409, 5432) +\
     v0o.trim(5432, 5470) + v0o.trim(5470, 5621) + v0o.trim(5621, 5699) + v0o.trim(5699, 5753) + v0o.trim(5753, 5829) +\
     v0o.trim(5829, 5877) + v0o.trim(5877, 5903) + v0o.trim(5903, 6219) + v0o.trim(6219, 6283) + v0o.trim(6283, 6309) +\
     v0o.trim(6309, 6397)
}
# at the end will be trim(6309, 6456)

if (c8_section == "129-160") {
v0 = v0o.trim(6398, 6456) + v0o.trim(6456, 6488) + v0o.trim(6488, 6523) + v0o.trim(6525, 6592) + v0o.trim(6592, 6707) + v0o.trim(6707, 7238) +\
     v0o.trim(7238, 7473) + v0o.trim(7473, 7699) + v0o.trim(7699, 7734) + v0o.trim(7734, 7949) + v0o.trim(7949, 8198) +\
     v0o.trim(8198, 8263) + v0o.trim(8263, 8271) + v0o.trim(8271, -1)
}

if (c8_section == "161-192") {
v0 = v0o.trim(8272, 8348) + v0o.trim(8348, 8380) + v0o.trim(8380, 8397) + v0o.trim(8397, 8560) + v0o.trim(8560, 8646) +\
     v0o.trim(8646, 8755) + v0o.trim(8755, 8824) + v0o.trim(8824, 8885) + v0o.trim(8885, 9059) + v0o.trim(9059, 9122) +\
     v0o.trim(9122, 9225) + v0o.trim(9225, 0)
}

# the 2019 render has v193-v213 (910 frames) and then goes on with v225 frame 21 (v0o 10131): v214-v224 (158 frames) blank
if (c8_section == "193-224") {
v0 = v0o.trim(9226, 9251) + v0o.trim(9251, 9401) + v0o.trim(9401, 9646) + v0o.trim(9646, 9701) + v0o.trim(9701, 9996) +\
     v0o.trim(9996, 10067) + v0o.trim(10067, 10129) + v0o.blankClip(length = 158) #+ v0o.blankClip(length = 180) + v0o.trim(10131, 0)
}

if (c8_section == "225-256") {
v0 = v0o.blankClip(length = 21) + v0o.trim(10131, 10154) + v0o.trim(10154, 10255) + v0o.trim(10255, 10333) +\
     v0o.trim(10333, 10584) + v0o.trim(10584, 10617) + v0o.trim(10617, 10785) + v0o.trim(10785, 11311) +\
     v0o.trim(11311, 11402) + v0o.trim(11402, 11463) + v0o.trim(11463, 12057) +\
     v0o.blankClip(length = 21) + v0o.trim(12058, 12066)
}

if (c8_section == "257-288") {
v0 = v0o.trim(12067, 12996) + v0o.trim(12996, 13189) + v0o.trim(13189, -1) + v0o.trim(13189, 14095) +\
     v0o.trim(14095, 14160) + v0o.trim(14160, 14535) + v0o.trim(14535, 14796) + v0o.trim(14796, -1) #14797) + v0o.trim(14797, 0)
}

if (c8_section == "289-320") {
v0 = v0o.trim(14797, -1) + v0o.trim(14797, 15195) + v0o.trim(15195, 15345) + v0o.trim(15347, 15389) + v0o.trim(15392, 15500) +\
     v0o.trim(15500, 15672) + v0o.trim(15674, 15920) + v0o.trim(15920, 15943) + v0o.trim(15943, 16161) + v0o.trim(16161, 16583) +\
     v0o.trim(16583, 16620) + v0o.trim(16620, 16921) + v0o.trim(16921, 17140)
}

if (c8_section == "321-352") {
v0 = v0o.trim(17141, 17336) + v0o.trim(17336, 17425) + v0o.trim(17425, 17601) + v0o.trim(17601, -1) + v0o.trim(17601, 17915) +\
     v0o.trim(17915, 18007) + v0o.trim(18007, 18679) + v0o.trim(18679, 18939) + v0o.trim(18939, 19072) + v0o.trim(19072, 19294) + v0o.trim(19294, -1)
}

if (c8_section == "353-384") {
v0 = v0o.trim(19295, 19405) + v0o.trim(19405, 19530) + v0o.trim(19530, 19673) + v0o.trim(19673, 19804) + v0o.trim(19804, 20326) +\
     v0o.trim(20326, 20675) + v0o.trim(20675, 20756) + v0o.trim(20756, 20860) + v0o.trim(20860, 21224) + v0o.trim(21224, 21416) +\
     v0o.trim(21416, 21631) + v0o.trim(21631, 21667) + v0o.trim(21667, 21785) + v0o.trim(21785, 22011) + v0o.trim(22011, 22100) + v0o.trim(22100, -1)
}

if (c8_section == "385-411") {
v0 = v0o.trim(22101, 22564) + v0o.trim(22564, 22703) + v0o.trim(22703, 22863) + v0o.trim(22863, 22872) + v0o.trim(22872, 22999) +\
     v0o.trim(22999, -1) + v0o.trim(22999, 23231) + v0o.trim(23231, 23488) + v0o.trim(23488, 23496) + v0o.trim(23496, 23687) +\
     v0o.trim(23687, 23752) + v0o.trim(23752, 23982) + v0o.trim(23982, 24055) +\
     v0o.trim(24055, -1).Loop(8) +\
     v0o.trim(24056, 24062).assumeFps(6).FrameRateConverter(Output="Flow", Preset="Slow", NewNum=18, NewDen=1, blksize=16).assumeFPS(18).trim(0, 16) +\
     v0o.trim(24062, 24071).assumeFps(9).FrameRateConverter(Output="Flow", Preset="Slow", NewNum=17, NewDen=1, blksize=16).assumeFPS(18).trim(0, 16) +\
     v0o.trim(24071, 24080) +\
     v0o.trim(24082, 24095) + v0o.trim(24095, -1)
}
# v409: the 720p has no picture for its last 8 frames (2K 73-80), so 24055 (2K 72) is held; v410: stretch retimed
# to the measured positions, last frame cut (JOB 34, 2027-01-02, tests\2027-01-02-v409-sync)
#################
Import(ScriptDir() + "clips.avs")    # the section's clips vNNN with the final film's cuts (shared with final.avs)

#return v138
#+79000550430
if (c8_section == "001-032") {
v1 = v001 + v002 + v003 + v004 + v005 + v006 + v007 + v008 + v009 + v010 + v011 + v012 + v013 + v014 + v015 + v016 +\
     v017 + v018 + v019 + v020 + v021 + v022 + v023 + v024 + v025 + v026 + v027 + v028 + v029 + v030 + v031 + v032 #+\
}
if (c8_section == "033-064") {
v1 = v033 + v034 + v035 + v036 + v037 + v038 + v039 + v040 + v041 + v042 + v043 + v044 + v045 + v046 + v047 + v048 +\
     v049 + v050 + v051 + v052 + v053 + v054 + v055 + v056 + v057 + v058/*+ v059*/+ v060 + v061 + v062 + v063 + v064
}
if (c8_section == "065-096") {
v1 = v065 + v066 + v067 + v068 + v069 + v070 + v071 + v072 + v073 + v074 + v075 + v076 + v077 + v078 + v079 + v080 +\
     v081 + v082 + v083 + v084 + v085 + v086 + v087 + v088 + v089 + v090 + v091 + v092 + v093 + v094 + v095 + v096
}
if (c8_section == "097-128") {
v1 = v097 + v098 + v099 + v100 + v101 + v102 + v103 + v104 + v105 + v106 + v107 + v108 + v109 + v110 + v111 + v112 +\
     v113 + v114 + v115 + v116/*+ v117*/+ v118 + v119 + v120 + v121 + v122 + v123 + v124 + v125 + v126 + v127 + v128
}
if (c8_section == "129-160") {
v1 = v129 + v130 + v131 + v132 + v133 + v134 + v135 + v136 + v137 + v138 + v139 + v140 + v141 + v142 + v143 + v144 +\
     v145 + v146 + v147 + v148 + v149 + v150 + v151 + v152/*+ v153 + v154 + v155*/+ v156 + v157 + v158 + v159 + v160
}
if (c8_section == "161-192") {
v1 = v161 + v162 + v163 + v164 + v165 + v166 + v167 + v168 + v169 + v170 + v171 + v172 + v173 + v174 + v175 + v176 +\
     v177 + v178 + v179 + v180 + v181 + v182 + v183 + v184 + v185 + v186 + v187 + v188 + v189 + v190 + v191 + v192
}
if (c8_section == "193-224") {
v1 = v193 + v194 + v195 + v196 + v197 + v198 + v199 + v200 + v201 + v202 + v203 + v204 + v205 + v206 + v207 + v208 +\
     v209 + v210 + v211 + v212 + v213 + v214 + v215 + v216 + v217 + v218 + v219 + v220 + v221 + v222 + v223 + v224
}
if (c8_section == "225-256") {
v1 = v225 + v226 + v227 + v228 + v229 + v230 + v231 + v232 + v233 + v234 + v235 + v236 + v237 + v238 + v239 + v240 +\
     v241 + v242 + v243 + v244 + v245 + v246 + v247 + v248 + v249 + v250 + v251 + v252 + v253 + v254 + v255 + v256
}
if (c8_section == "257-288") {
v1 = v257 + v258 + v259 + v260 + v261 + v262 + v263 + v264 + v265 + v266 + v267 + v268 + v269 + v270 + v271 + v272 +\
     v273 + v274 + v275 + v276 + v277 + v278 + v279 + v280 + v281 + v282 + v283 + v284 + v285 + v286 + v287 + v288
}
if (c8_section == "289-320") {
v1 = v289 + v290 + v291 + v292 + v293 + v294 + v295 + v296 + v297 + v298 + v299 + v300 + v301 + v302 + v303 + v304 +\
     v305 + v306 + v307 + v308 + v309 + v310 + v311 + v312 + v313 + v314 + v315/*+ v316*/+ v317 + v318 + v319 + v320
}
if (c8_section == "321-352") {
v1 = v321 + v322 + v323 + v324/*+ v325*/+ v326 + v327 + v328 + v329 + v330 + v331 + v332 + v333 + v334 + v335 + v336 +\
     v337 + v338 + v339 + v340 + v341 + v342 + v343 + v344 + v345 + v346 + v347 + v348 + v349 + v350 + v351 + v352
}
if (c8_section == "353-384") {
v1 = v353 + v354 + v355 + v356 + v357 + v358 + v359 + v360 + v361 + v362 + v363 + v364 + v365 + v366 + v367 + v368 +\
     v369 + v370 + v371 + v372 + v373 + v374 + v375 + v376 + v377 + v378 + v379 + v380 + v381 + v382 + v383 + v384
}
if (c8_section == "385-411") {
v1 =  v385 + v386 + v387 + v388 + v389 + v390 + v391 + v392 + v393 + v394 + v395 + v396 + v397 + v398 + v399 + v400 +\
      v401 + v402 + v403 + v404 + v405 + v406 + v407 + v408 + v409 + v410 + v411
}

#return v0
return v0.interleave(v1.ConvertToYV12())
