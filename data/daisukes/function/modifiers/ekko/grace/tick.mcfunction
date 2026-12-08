# As a protected player: at least 1 s (the client must tell the server it landed) and until they land
scoreboard players remove @s[scores={daisukes.ek_gr=1..}] daisukes.ek_gr 1
execute if score @s daisukes.ek_gr matches ..0 if predicate daisukes:ekko/on_ground run function daisukes:modifiers/ekko/grace/end
