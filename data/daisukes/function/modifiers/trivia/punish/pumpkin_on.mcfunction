# As a player without the pumpkin on: a helmet they wear flies off, and the pumpkin goes on. Another modifier's item on
# their head stays (so no pumpkin)
function daisukes:modifiers/trivia/punish/throw {s: "armor.head", v: 250}
execute unless items entity @s armor.head * run item replace entity @s armor.head with minecraft:carved_pumpkin[minecraft:enchantments={"minecraft:binding_curse": 1, "minecraft:vanishing_curse": 1}, minecraft:custom_data={daisukes_trivia: {}}]
