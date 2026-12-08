# Too Much Chocoflakes (formerly Heavyweight): every fall of 2 blocks or more sinks the ground where you land, as many
# blocks as you fell. You drop into the hole and it sinks again (at most 2 times in a row).
#  daisukes.weight: values (#...) and, per player, the height they jumped from (hundredths of a block)
#  daisukes.weight_fall: distance fallen so far   daisukes.weight_hits: hits in a row   daisukes.weight_last: tick of the last hit   daisukes.weight_dead: deaths
scoreboard objectives add daisukes.weight dummy
scoreboard objectives add daisukes.weight_fall dummy
scoreboard objectives add daisukes.weight_hits dummy
scoreboard objectives add daisukes.weight_last dummy
scoreboard objectives add daisukes.weight_dead deathCount
scoreboard players set #now daisukes.weight 0
scoreboard players set #100 daisukes.weight 100

# Values
#  #min: from how much fall, in hundredths of a block (200 = 2 blocks)
scoreboard players set #min daisukes.weight 101
#  #depth: at most how many blocks it sinks each time
scoreboard players set #depth daisukes.weight 8
#  #chain: hits in a row (you drop into the hole and it sinks again...) before stopping
scoreboard players set #chain daisukes.weight 2
#  #window: ticks for the next hit to count as in a row (otherwise it's the first again). 60 = 3 s
scoreboard players set #window daisukes.weight 80
#  #margin: if you went down much more than you fell (a pearl, a teleport) it doesn't count. In hundredths of a block
scoreboard players set #margin daisukes.weight 500
#  Volume of the two hit sounds
data modify storage daisukes:weight sound set value {smash: 0.6, anvil: 0.25}
