# Macro {yaw}. As a player, where they are: the ray leaves the eyes, horizontal, towards yaw. "anchored feet" after
# moving to the eyes: otherwise each ^ ^ ^1 would add the eye height again
$execute anchored eyes positioned ^ ^ ^ anchored feet rotated $(yaw) 0 run function daisukes:modifiers/power_plants/patch/step
