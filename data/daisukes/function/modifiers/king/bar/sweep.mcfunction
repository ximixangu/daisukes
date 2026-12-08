# Every second. Bars of crowns that aren't there (a /kill, or in a chunk that unloaded): seen by nobody, otherwise they
# would stay frozen on screen. If the crown comes back (chunk loaded), bar/update shows them again
data modify storage daisukes:king sweep set from storage daisukes:king bars
execute if data storage daisukes:king sweep[0] run function daisukes:modifiers/king/bar/sweep_loop
