# Looks at what's in S (a) and in T (b)
data remove storage daisukes:shift a
data remove storage daisukes:shift b
$function daisukes:modifiers/hotbar_shift/read {slot:"hotbar.$(s)"}
data modify storage daisukes:shift a set from storage daisukes:shift x
$function daisukes:modifiers/hotbar_shift/read {slot:"hotbar.$(t)"}
data modify storage daisukes:shift b set from storage daisukes:shift x
# T has an item: S gets T's item disguised as S's, and T a fake copy of T
execute if data storage daisukes:shift b run return run function daisukes:modifiers/hotbar_shift/apply_full with storage daisukes:shift args
# T is empty and S isn't: S gets a fake copy of S (their hand is really empty)
execute if data storage daisukes:shift a run function daisukes:modifiers/hotbar_shift/apply_hand with storage daisukes:shift args
