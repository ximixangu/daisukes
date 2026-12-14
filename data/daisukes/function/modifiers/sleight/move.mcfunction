# Moves an item from one slot to another and, if disguised, removes the disguise
$function daisukes:modifiers/sleight/read {slot:"$(from)"}
$item replace entity @s $(from) with air
function daisukes:modifiers/sleight/strip
$function daisukes:modifiers/sleight/write {slot:"$(to)"}
