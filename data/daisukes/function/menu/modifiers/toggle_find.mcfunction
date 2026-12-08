# Which modifier it is (menu/modifiers/toggle). If the index doesn't exist, args.id stays unset and nothing happens
$data modify storage daisukes:menu args.id set from storage daisukes:registry modifiers[$(index)]
