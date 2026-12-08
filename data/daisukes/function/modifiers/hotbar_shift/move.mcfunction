# Moves an item from one slot to another and, if disguised, removes the disguise
$function daisukes:modifiers/hotbar_shift/read {slot:"$(from)"}
$item replace entity @s $(from) with air
function daisukes:modifiers/hotbar_shift/strip
$function daisukes:modifiers/hotbar_shift/write {slot:"$(to)"}
