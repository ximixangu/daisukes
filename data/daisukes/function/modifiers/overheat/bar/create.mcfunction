# Macro {id}. As a player: their heat bar, only they see it (if it exists, add fails and that's it)
$bossbar add daisukes:heat_$(id) ""
$bossbar set daisukes:heat_$(id) players @s
$execute store result bossbar daisukes:heat_$(id) max run scoreboard players get #max daisukes.heat
