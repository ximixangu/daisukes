# As each living (@e) non-spectator player, at their feet
execute unless score @s daisukes.km_s matches 1.. run function daisukes:modifiers/katamari/join
execute if score @s daisukes.km_dead matches 1.. run function daisukes:modifiers/katamari/died
execute if score @s daisukes.km_kills matches 1.. run function daisukes:modifiers/katamari/feed/kills
execute if score @s daisukes.km_ph = #clock daisukes.km run function daisukes:modifiers/katamari/second

# Crushes what it finds, every other tick (before checking if stuck: maybe that makes room). Sneaking walks on tiptoe:
# crushes nothing and makes no footstep sounds
execute if score #odd daisukes.km matches 0 if score @s daisukes.km_s matches 101.. unless predicate daisukes:katamari/sneaking run function daisukes:modifiers/katamari/crush/start

# Stuck (eyes inside a suffocating block: stone, dirt...; not leaves or glass): shrinks one step each tick until it fits
# again
execute if score @s daisukes.km_s matches 101.. anchored eyes positioned ^ ^ ^ unless block ~ ~ ~ #daisukes:katamari/no_squeeze run return run function daisukes:modifiers/katamari/squeeze

# Grows one step every 2 ticks while the mass allows it
scoreboard players remove @s[scores={daisukes.km_cd=1..}] daisukes.km_cd 1
execute if score @s daisukes.km_cd matches ..0 if score @s daisukes.km_s < #max daisukes.km if score @s daisukes.km_mass >= @s daisukes.km_need run function daisukes:modifiers/katamari/grow/try

execute if predicate daisukes:katamari/sneaking run return run function daisukes:modifiers/katamari/quiet
execute if score #steps daisukes.km matches 1.. if score @s daisukes.km_s >= #steps daisukes.km run return run function daisukes:modifiers/katamari/steps
function daisukes:modifiers/katamari/quiet
