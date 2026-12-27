execute as @s[scores={travelPoint=39},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":12}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=12,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=38},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":11}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=11,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=37},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":10}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=10,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=36},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":8}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=8,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=35},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":7}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=7,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=34},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":5}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=5,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=33},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":4}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=4,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=32},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":2}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=2,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=31},tag=offhandCanBeReplaced,nbt=!{Inventory:[{id:"minecraft:carrot_on_a_stick",Slot:-106b,components:{"minecraft:damage":1}}]}] run item replace entity @s weapon.offhand with minecraft:carrot_on_a_stick[minecraft:damage=1,minecraft:unbreakable={},minecraft:custom_data={qDetect:1b,fDetect:1b}]
execute as @s[scores={travelPoint=31}] at @s run effect give @s minecraft:levitation 1 255 true
execute as @s[scores={travelPoint=31}] run tag @s add isLevitating
execute as @s[scores={travelPoint=30}] at @s run tp @s 8032.30 80.72 74.94 336.94 -12
execute as @s[scores={travelPoint=30}] run tag @s add fog
execute as @s[scores={travelPoint=30}] run function hp:misc/update_bossbars
execute as @s[scores={travelPoint=29}] at @s run tp @s 8032.30 80.72 74.94 336.94 -11
execute as @s[scores={travelPoint=29}] at @s run effect clear @s minecraft:levitation
execute as @s[scores={travelPoint=29}] run tag @s remove isLevitating
execute as @s[scores={travelPoint=0}] run tag @s remove inTravelPoint
execute as @s[scores={travelPoint=0}] run tag @s remove travelPointPatronus1
