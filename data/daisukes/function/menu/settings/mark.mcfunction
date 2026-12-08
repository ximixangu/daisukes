# Macro {i: index of a preset button, label}. That preset comes back marked as just chosen
$data modify storage daisukes:menu dialog.actions[$(i)].label set from storage daisukes:menu mark.label
