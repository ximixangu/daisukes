# Modifiers disabled in the menu (daisukes:settings disabled, menu/modifiers) don't enter the pool: they never come
# up, and the rest (incompatibilities, no repeats) works the same
$execute if data storage daisukes:settings disabled.$(id) run return 0
$data modify storage daisukes:temp pool append value {id: "$(id)"}
