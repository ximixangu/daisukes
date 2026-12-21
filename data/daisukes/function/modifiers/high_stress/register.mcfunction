data modify storage daisukes:registry modifiers append value "high_stress"
data modify storage daisukes:texts map.high_stress set value {text: "High Stress", color: "red", bold: true}
data modify storage daisukes:texts desc.high_stress set value "After taking damage, the next hit kills you. Survive a few seconds and you heal fully."
# Contagion's wither keeps hurting, so the half heart is a sure death. And surviving heals you fully, which UHC forbids
data modify storage daisukes:registry incompatible.high_stress set value ["contagion", "uhc"]
