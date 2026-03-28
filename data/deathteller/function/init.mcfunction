schedule function deathteller:send_message 3600s replace

forceload add 0 0 0 0
execute unless entity @e[tag=deathteller.deaths,type=minecraft:text_display] run summon text_display 0 100 0 {billboard:"vertical",Tags:["deathteller.deaths"],CustomName:"k. A.",text:[{"bold":true,"color":"gold","text":"Top Tode:"},{"bold":false,"color":"gold","text":"\n1. "},{"bold":true,"color":"yellow","selector":"@s"},{"bold":false,"text":" ("},{"bold":true,"color":"yellow","score":{"name":"#1","objective":"deaths"}},{"bold":false,"color":"gold","text":")\n2. "},{"bold":true,"color":"yellow","selector":"@s"},{"bold":false,"text":" ("},{"bold":true,"color":"yellow","score":{"name":"#2","objective":"deaths"}},{"bold":false,"color":"gold","text":")\n3. "},{"bold":true,"color":"yellow","selector":"@s"},{"bold":false,"text":" ("},{"bold":true,"color":"yellow","score":{"name":"#3","objective":"deaths"}},{"bold":false,"text":")"}]}

scoreboard objectives add deaths deathCount "Tode"
scoreboard objectives add kills playerKillCount "Tötungen"
scoreboard objectives add totalKills totalKillCount "Alle tötungen"

scoreboard players add #1 deaths 0
scoreboard players add #2 deaths 0
scoreboard players add #3 deaths 0