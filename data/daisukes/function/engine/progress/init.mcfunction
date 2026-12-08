# New game: time played 0, Nether and End not visited, no goals (blaze rod, piglin trade, stronghold), no victory
scoreboard players set #elapsed daisukes.engine 0
scoreboard players set #nether_reached daisukes.engine 0
scoreboard players set #end_reached daisukes.engine 0
scoreboard players set #blaze_reached daisukes.engine 0
scoreboard players set #piglin_reached daisukes.engine 0
scoreboard players set #nether_goals daisukes.engine 0
scoreboard players set #nether_goals_time daisukes.engine 0
scoreboard players set #stronghold_reached daisukes.engine 0
scoreboard players set #alternate daisukes.engine 0
# Goals count again from zero
advancement revoke @a only daisukes:progress/blaze_rod
advancement revoke @a only daisukes:progress/piglin_trade
advancement revoke @a only daisukes:progress/stronghold
scoreboard players set #victory daisukes.engine 0
scoreboard players set #defeat daisukes.engine 0
scoreboard players set #slain daisukes.victory 0
scoreboard players set #initialized daisukes.engine 1

# Modifiers saved by debug/stop belonged to the previous game
data remove storage daisukes:state stopped

# If the last game's celebration is still going (fireworks, music), it ends
function daisukes:victory/clear
