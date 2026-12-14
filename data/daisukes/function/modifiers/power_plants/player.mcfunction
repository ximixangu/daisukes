# As a player in survival or adventure, where they are (every tick). Countdown to their next patch of sprouts;
# whoever just joined (or just started) has none and waits #first ticks
execute unless score @s daisukes.plant matches -2147483648.. run scoreboard players operation @s daisukes.plant = #first daisukes.plant
scoreboard players remove @s daisukes.plant 1
execute if score @s daisukes.plant matches ..0 run function daisukes:modifiers/power_plants/patch/try
