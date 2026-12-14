# The copy of the empty hand gets the kept item's count again (in case they threw some)
$data modify storage daisukes:shift src set from storage daisukes:shift p."$(u)".item
function daisukes:modifiers/sleight/hand
$function daisukes:modifiers/sleight/write {slot:"hotbar.$(s)"}
