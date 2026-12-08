# Macro {x, y, z, dim}: as the player, takes them where they were (relative from 0 0 0: an absolute coordinate without
# decimals, like 12, would get 0.5 added). Keeps where they look
$execute in $(dim) positioned 0.0 0.0 0.0 run tp @s ~$(x) ~$(y) ~$(z)
