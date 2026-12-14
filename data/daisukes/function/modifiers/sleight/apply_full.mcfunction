data modify storage daisukes:shift x set from storage daisukes:shift b
function daisukes:modifiers/sleight/disguise
$function daisukes:modifiers/sleight/write {slot:"hotbar.$(s)"}
data modify storage daisukes:shift src set from storage daisukes:shift b
function daisukes:modifiers/sleight/fake
$function daisukes:modifiers/sleight/write {slot:"hotbar.$(t)"}
$function daisukes:modifiers/sleight/save {u:$(u),s:$(s),t:$(t)}
