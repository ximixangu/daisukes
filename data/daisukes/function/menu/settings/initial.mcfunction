# Marks the saved option of each list as the initial one (menu/settings/show)
$data modify storage daisukes:menu dialog.inputs[{key: "mode"}].options[{id: "$(mode)"}].initial set value true
$data modify storage daisukes:menu dialog.inputs[{key: "start"}].options[{id: "$(start)"}].initial set value true
$data modify storage daisukes:menu dialog.inputs[{key: "max"}].options[{id: "$(max)"}].initial set value true
$data modify storage daisukes:menu dialog.inputs[{key: "change"}].options[{id: "$(change)"}].initial set value true
