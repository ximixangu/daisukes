# The trail is in time order: break the first ones until one isn't due yet
execute store result score #t daisukes.ice_run run data get storage daisukes:ice_run trail[0].t
execute if score #t daisukes.ice_run > #now daisukes.ice_run run return 0

data modify storage daisukes:ice_run pos set from storage daisukes:ice_run trail[0]
data remove storage daisukes:ice_run trail[0]
execute store result score #ok daisukes.ice_run run function daisukes:modifiers/ice_run/break_ice with storage daisukes:ice_run pos

# Area not loaded (e.g. the player died and respawned far away): try again in 1 s
execute if score #ok daisukes.ice_run matches 0 run function daisukes:modifiers/ice_run/retry_later

execute if data storage daisukes:ice_run trail[0] run function daisukes:modifiers/ice_run/break_due
