# As the pulse. oc: ticks since the death; oc_a1: since it touched the ground; oc_a2: since the discharge. Goes down to
# the ground (or water), warns and, at #pulse_delay (and at least 4 ticks after touching the ground), discharges
scoreboard players add @s daisukes.oc 1
execute unless entity @a[distance=..48] run return run kill @s
execute if entity @s[tag=daisukes.oc_done] run return run function daisukes:modifiers/overcharge/pulse/after with storage daisukes:overcharge config
execute unless entity @s[tag=daisukes.oc_landed] run function daisukes:modifiers/overcharge/pulse/fall
# If it hasn't found ground in 2 s (died very high up), it fades
execute unless entity @s[tag=daisukes.oc_landed] if score @s daisukes.oc matches 40.. run return run kill @s
execute unless entity @s[tag=daisukes.oc_landed] run return 0
scoreboard players add @s daisukes.oc_a1 1
execute if score @s daisukes.oc >= #pulse_delay daisukes.oc if score @s daisukes.oc_a1 matches 4.. run return run function daisukes:modifiers/overcharge/pulse/discharge with storage daisukes:overcharge config
function daisukes:modifiers/overcharge/pulse/charge with storage daisukes:overcharge config
