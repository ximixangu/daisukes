# As the player, where they are: they suddenly look straight at the sky or straight at the ground, at random; if
# they're almost looking there already (less than 30 degrees off), the other way, so it's always noticeable. The ~
# is the horizontal turn they already had: the way they're walking doesn't change
function daisukes:modifiers/drifting/wait
execute if entity @s[x_rotation=-90..-60] run return run rotate @s ~ 90
execute if entity @s[x_rotation=60..90] run return run rotate @s ~ -90
execute store result score #r daisukes.drifting run random value 0..1
execute if score #r daisukes.drifting matches 0 run return run rotate @s ~ -90
rotate @s ~ 90
