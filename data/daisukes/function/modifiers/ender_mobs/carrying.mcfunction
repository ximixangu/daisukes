# As a mob: returns 1 if a player or a mob rides it (markers and other modifier entities don't count)
execute on passengers unless entity @s[type=#daisukes:non_mob] run return 1
return fail
