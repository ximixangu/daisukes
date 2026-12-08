# As a segment that stops being one (the oldest of a tail too long, one of whoever died or is gone, the end of the
# modifier): no longer counts or hurts, shrinks in 4 ticks and seg/fade removes it
tag @s remove daisukes.sn_seg
tag @s remove daisukes.sn_fresh
tag @s remove daisukes.sn_armed
tag @s remove daisukes.sn_new
tag @s remove daisukes.sn_flash
tag @s remove daisukes.sn_orphan
tag @s add daisukes.sn_dying
scoreboard players set @s daisukes.sn_t 5
data merge entity @s {start_interpolation: 0, interpolation_duration: 4, transformation: {translation: [0.495f, 0.495f, 0.495f], scale: [0.01f, 0.01f, 0.01f]}}
