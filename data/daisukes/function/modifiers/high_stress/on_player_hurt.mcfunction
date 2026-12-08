# Reward of the high_stress/player_hurt advancement: as the player who took damage.
# Not revoked here: while stressed it doesn't fire again (restore revokes it, or tick if they're not stressed)
execute if data storage daisukes:state {active: ["high_stress"]} run function daisukes:modifiers/high_stress/stress
