# Default name: item.minecraft.<id> or, if it doesn't exist, block.minecraft.<id>
$data modify storage daisukes:shift look.n.extra append value {translate:"item.minecraft.$(k)",fallback:"%s",with:[{translate:"block.minecraft.$(k)"}]}
