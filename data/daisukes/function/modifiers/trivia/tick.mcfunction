scoreboard players add #now daisukes.trivia 1
# Answers (the dialog's buttons)
execute as @a[gamemode=!spectator,scores={daisukes.trivia_a=1..}] at @s run function daisukes:modifiers/trivia/answer
execute as @a[gamemode=!spectator,scores={daisukes.trivia_a=..-1}] at @s run function daisukes:modifiers/trivia/answer
# Whoever became a spectator loses their question
execute as @a[gamemode=spectator,tag=daisukes.trivia_ask] run function daisukes:modifiers/trivia/cancel
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/trivia/player
execute as @e[type=minecraft:marker,tag=daisukes.trivia_web] at @s run function daisukes:modifiers/trivia/punish/web_tick
