# Macro {active}: activates one modifier of the new roll (engine/activate_active_loop)
$function daisukes:modifiers/$(active)/activate

# Challenge Mode advancement tab: the modifier shows up as discovered
$advancement grant @a only daisukes:gui/modifiers/$(active)
