# If the block has this property with this value, the falling block does too (otherwise the macro fails and nothing
# happens)
$execute if block ~ ~ ~ $(block)[$(p)=$(v)] run data modify storage daisukes:falling state.Properties.$(p) set value "$(v)"
