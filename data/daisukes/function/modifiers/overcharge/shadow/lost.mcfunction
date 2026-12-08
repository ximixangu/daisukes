# As a shadow that didn't find its rideable mob this tick. No pulse if it's not from this game (no id), if it was a
# leaving trader llama or if the mob is still there (it moved away suddenly: teleport, portal...). Otherwise it died:
# pulse where it was
execute unless predicate daisukes:overcharge/tracked run return run kill @s
execute if entity @s[tag=daisukes.oc_leaving] run return run kill @s
scoreboard players operation #t daisukes.oc = @s daisukes.oc_id
execute if entity @e[tag=daisukes.oc_ride,predicate=daisukes:overcharge/is_t] run return run kill @s
execute positioned ~ ~0.9 ~ run function daisukes:modifiers/overcharge/pulse/start
kill @s
