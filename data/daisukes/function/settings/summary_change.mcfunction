# How often modifiers change (settings/summary)
$data modify storage daisukes:menu summary.extra[2] set value "change every $(change_name)"
$execute if score #end_fast daisukes.config matches 1 run data modify storage daisukes:menu summary.extra[2] set value "change every $(change_name) ($(half_name) in the End)"
