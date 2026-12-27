scoreboard players operation @s manaAmount = @s maxManaAmount
execute at @s anchored eyes run particle minecraft:dust{color:[0.5f,0.5f,1f],scale:1f} ^ ^ ^1 0.25 0.25 0.25 0.1 10
execute at @s run playsound minecraft:custom.ui.consumable.drink master @s
execute at @s run playsound minecraft:custom.ui.event2 master @s
