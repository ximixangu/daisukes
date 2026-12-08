# Macro {yaw, dist, up}. At the chosen column, block center and up blocks above the feet (util/teleport checks 1):
# on land (tp/scan) or in water (tp/swim)
$execute if score #mode daisukes.em matches 0 rotated $(yaw) 0 positioned ^ ^ ^$(dist) align xyz positioned ~0.5 ~$(up) ~0.5 run function daisukes:modifiers/ender_mobs/tp/scan
$execute if score #mode daisukes.em matches 1 rotated $(yaw) 0 positioned ^ ^ ^$(dist) align xyz positioned ~0.5 ~$(up) ~0.5 run function daisukes:modifiers/ender_mobs/tp/swim
