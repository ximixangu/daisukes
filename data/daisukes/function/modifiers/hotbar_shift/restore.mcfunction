# 1) The fake copy goes (in T; or in S if T was empty)
$execute if items entity @s hotbar.$(t) *[custom_data~{daisukes_shift:{j:1b}}] run item replace entity @s hotbar.$(t) with air
$execute if items entity @s hotbar.$(s) *[custom_data~{daisukes_shift:{j:1b}}] run item replace entity @s hotbar.$(s) with air
# 2) What's in S is what they really held (even if used up or transformed): back to T
$execute if items entity @s hotbar.$(s) * unless items entity @s hotbar.$(t) * run function daisukes:modifiers/hotbar_shift/move {from:"hotbar.$(s)",to:"hotbar.$(t)"}
# 3) S's item, kept aside, goes back to its place
execute if data storage daisukes:shift e.item run function daisukes:modifiers/hotbar_shift/unstash with storage daisukes:shift e
