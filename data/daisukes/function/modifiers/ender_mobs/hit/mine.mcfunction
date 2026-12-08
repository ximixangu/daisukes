# As a mob near the hitting player: returns 1 if that player just hit it. Its last attacker is the player (tag em_me;
# only their NBT is read) and HurtTime is 10: mobs they hit earlier have it lower already
execute unless function daisukes:modifiers/ender_mobs/hit/attacker run return fail
execute if entity @s[nbt={HurtTime: 10s}] run return 1
return fail
