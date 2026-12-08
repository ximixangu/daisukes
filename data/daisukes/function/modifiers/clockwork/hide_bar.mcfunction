# As a player who isn't playing (creative, spectator): their bar is hidden
execute store result storage daisukes:clockwork n int 1 run scoreboard players get @s daisukes.cw
function daisukes:modifiers/clockwork/bar/hide with storage daisukes:clockwork
