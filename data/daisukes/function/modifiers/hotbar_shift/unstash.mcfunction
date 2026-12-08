# Puts the kept item back in S; if S is taken, it drops at the player's feet (and they pick it up at once)
data modify storage daisukes:shift x set from storage daisukes:shift e.item
$execute unless items entity @s hotbar.$(s) * run return run function daisukes:modifiers/hotbar_shift/write {slot:"hotbar.$(s)"}
function daisukes:modifiers/hotbar_shift/give
