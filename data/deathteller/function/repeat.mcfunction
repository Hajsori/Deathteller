execute as @a if score @s deaths > #1 deaths run tag @s add deathteller.death1
execute as @a if score @s deaths > #2 deaths if score @s deaths < #1 deaths run tag @s add deathteller.death2
execute as @a if score @s deaths > #3 deaths if score @s deaths < #2 deaths run tag @s add deathteller.death3

execute as @a[tag=deathteller.death1] store result score #1 deaths run scoreboard players get @s deaths
execute as @a[tag=deathteller.death2] store result score #2 deaths run scoreboard players get @s deaths
execute as @a[tag=deathteller.death3] store result score #3 deaths run scoreboard players get @s deaths

execute if entity @a[tag=deathteller.death1] run data modify entity @n[type=minecraft:text_display] text.extra[3] set value {"score":{"name":"@a[tag=deathteller.death1]","objective":"deaths"},"color":"yellow"}
execute if entity @a[tag=deathteller.death2] run data modify entity @n[type=minecraft:text_display] text.extra[7] set value {"score":{"name":"@a[tag=deathteller.death2]","objective":"deaths"},"color":"yellow"}
execute if entity @a[tag=deathteller.death3] run data modify entity @n[type=minecraft:text_display] text.extra[11] set value {"score":{"name":"@a[tag=deathteller.death3]","objective":"deaths"},"color":"yellow"}

execute if entity @a[tag=deathteller.death1] run data modify entity @n[type=minecraft:text_display] text.extra[1] set value {"selector": "@a[tag=deathteller.death1]","color":"yellow"}
execute if entity @a[tag=deathteller.death2] run data modify entity @n[type=minecraft:text_display] text.extra[5] set value {"selector": "@a[tag=deathteller.death2]","color":"yellow"}
execute if entity @a[tag=deathteller.death3] run data modify entity @n[type=minecraft:text_display] text.extra[9] set value {"selector": "@a[tag=deathteller.death3]","color":"yellow"}

tag @a[tag=deathteller.death1] remove deathteller.death1
tag @a[tag=deathteller.death2] remove deathteller.death2
tag @a[tag=deathteller.death3] remove deathteller.death3