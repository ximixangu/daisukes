# The inventory changed: the illusion must be redone next tick. If the modifier is no longer active, it stops listening
execute unless predicate daisukes:hotbar_shift/active run return 0
advancement revoke @s only daisukes:hotbar_shift/changed
scoreboard players set @s daisukes.shift_dirty 1
