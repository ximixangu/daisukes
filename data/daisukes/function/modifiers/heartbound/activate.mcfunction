# Don't Blink: each player has a creaking bound to them for the whole modifier (it only moves when nobody looks at it).
# It can't die, always follows (if left behind it comes out behind them again), is 50 % faster and deals 50 % more damage.
#  daisukes.heart: globals, number of each player and of their creaking   daisukes.heart_t: time until it comes (player), seconds far away (creaking)
#  daisukes.heart_l: last tick each player was seen   daisukes.heart_s: ticks of shaking left (creaking)
scoreboard objectives add daisukes.heart dummy
scoreboard objectives add daisukes.heart_t dummy
scoreboard objectives add daisukes.heart_l dummy
scoreboard objectives add daisukes.heart_s dummy
scoreboard players set #now daisukes.heart 0
scoreboard players set #next daisukes.heart 0
scoreboard players set #sec daisukes.heart 0
scoreboard players set #40 daisukes.heart 40

# Intro: the pale forest wakes up around everyone
execute as @a at @s run function daisukes:modifiers/heartbound/intro
