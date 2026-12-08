# T's fake copy follows the real item in hand (count, durability, loaded crossbow...)
$function daisukes:modifiers/hotbar_shift/read {slot:"hotbar.$(s)"}
function daisukes:modifiers/hotbar_shift/strip
data modify storage daisukes:shift src set from storage daisukes:shift x
function daisukes:modifiers/hotbar_shift/fake
$function daisukes:modifiers/hotbar_shift/write {slot:"hotbar.$(t)"}
