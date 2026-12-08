# Macro {text, pitch} (victory/title): the title with one more letter, and its note for everyone
$title @a title {text: "$(text)", color: "gold", bold: true}
$execute as @a at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 $(pitch)
