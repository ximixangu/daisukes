# Whoever isn't stressed must be able to fire the advancement (in case it stayed granted from another time, e.g. they
# were offline when it activated)
execute as @a unless score @s daisukes.high_stress matches 1.. run advancement revoke @s only daisukes:high_stress/player_hurt

# Countdown of the stressed ones
execute as @a[scores={daisukes.high_stress=1..}] run function daisukes:modifiers/high_stress/countdown
