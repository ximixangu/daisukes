# Progression text of the over time mode (settings/summary)
$data modify storage daisukes:menu progression set value {text: "$(start) at the start, +1 every $(every_name)"}
$execute if score #max_count daisukes.config matches 1.. run data modify storage daisukes:menu progression set value {text: "$(start) at the start, +1 every $(every_name), max $(max)"}
