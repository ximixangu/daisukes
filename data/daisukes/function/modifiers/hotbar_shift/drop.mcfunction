# Marked item on the ground: the fake one disappears and the disguised one goes back to how it was
execute if items entity @s contents *[custom_data~{daisukes_shift:{j:1b}}] run return run kill @s
function daisukes:modifiers/hotbar_shift/fix_nbt {src:"entity @s",path:"Item"}
