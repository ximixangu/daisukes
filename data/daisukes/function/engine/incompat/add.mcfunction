# Macro {a: "modifier", b: "modifier"}: a and b can't come up together (recorded both ways)

# Warning if the name isn't a registered modifier (usually a typo)
$execute unless data storage daisukes:registry {modifiers: ["$(b)"]} run tellraw @a [{text: "[Daisuke's] ", color: "dark_red"}, {text: "Incompatible with a modifier that doesn't exist: ", color: "gray"}, {text: "$(a) -> $(b)", color: "yellow"}]

$execute unless data storage daisukes:registry conflicts.$(a)[{id: "$(b)"}] run data modify storage daisukes:registry conflicts.$(a) append value {id: "$(b)"}
$execute unless data storage daisukes:registry conflicts.$(b)[{id: "$(a)"}] run data modify storage daisukes:registry conflicts.$(b) append value {id: "$(a)"}
