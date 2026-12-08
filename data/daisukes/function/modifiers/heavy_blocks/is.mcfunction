# This block is of the item's type (if the item isn't a block, the macro fails)
$execute if block ~ ~ ~ $(block) run return 1
return 0
