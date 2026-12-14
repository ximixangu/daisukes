# T's fake copy follows the real item in hand (count, durability, loaded crossbow...)
$function daisukes:modifiers/sleight/read {slot:"hotbar.$(s)"}
function daisukes:modifiers/sleight/strip
data modify storage daisukes:shift src set from storage daisukes:shift x
function daisukes:modifiers/sleight/fake
$function daisukes:modifiers/sleight/write {slot:"hotbar.$(t)"}
