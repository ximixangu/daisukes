# Macro {block, damage}. As a bitten player, at the segment's center: a tiny hit from the segment that knocks them back
# (like Overcharge's beams), and the damage (magic: armor doesn't reduce it; magic alone doesn't knock back)
damage @s 0.01 minecraft:sting at ~ ~ ~
$damage @s $(damage) minecraft:magic
scoreboard players operation @s daisukes.sn_cd = #cooldown daisukes.sn
$particle minecraft:block{block_state: "$(block)"} ~ ~ ~ 0.3 0.3 0.3 0 16
particle minecraft:item_slime ~ ~ ~ 0.3 0.3 0.3 0 8
playsound minecraft:entity.cat.hiss hostile @a ~ ~ ~ 0.9 1.3
playsound minecraft:block.note_block.bit hostile @s ~ ~ ~ 1 0.5
