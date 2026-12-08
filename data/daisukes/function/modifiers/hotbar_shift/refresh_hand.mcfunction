# The copy of the empty hand gets the kept item's count again (in case they threw some)
$data modify storage daisukes:shift src set from storage daisukes:shift p."$(u)".item
function daisukes:modifiers/hotbar_shift/hand
$function daisukes:modifiers/hotbar_shift/write {slot:"hotbar.$(s)"}
