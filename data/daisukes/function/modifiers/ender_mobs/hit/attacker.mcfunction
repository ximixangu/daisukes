# As a mob: returns 1 if its last attacker is the hitting player (tag em_me)
execute on attacker if entity @s[tag=daisukes.em_me] run return 1
return fail
