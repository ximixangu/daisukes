# Macro {top, eye, c, e}. As a player, at their feet: with the new size, the top of the head (center and four corners)
# and the eyes (center and the corners of their box) must be in free space
$execute unless block ~ ~$(top) ~ #daisukes:katamari/room run return 0
$execute unless block ~$(c) ~$(top) ~$(c) #daisukes:katamari/room run return 0
$execute unless block ~-$(c) ~$(top) ~$(c) #daisukes:katamari/room run return 0
$execute unless block ~$(c) ~$(top) ~-$(c) #daisukes:katamari/room run return 0
$execute unless block ~-$(c) ~$(top) ~-$(c) #daisukes:katamari/room run return 0
$execute unless block ~ ~$(eye) ~ #daisukes:katamari/room run return 0
$execute unless block ~$(e) ~$(eye) ~$(e) #daisukes:katamari/room run return 0
$execute unless block ~-$(e) ~$(eye) ~$(e) #daisukes:katamari/room run return 0
$execute unless block ~$(e) ~$(eye) ~-$(e) #daisukes:katamari/room run return 0
$execute unless block ~-$(e) ~$(eye) ~-$(e) #daisukes:katamari/room run return 0
scoreboard players set #ok daisukes.km 1
