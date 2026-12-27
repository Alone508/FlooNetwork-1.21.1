# These are items that don't need to be read unless they are on screen. Things like clothes and quickslot items need to be read so I can make sure they still exist, and remove them if they dont.

#################
#     Books     #
#################
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.FantasticBeasts.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 39
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.StandardBookOfSpells.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 40
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MagicalDraftsAndPotions.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 41
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TheDarkForces.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 42
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.GuideToTransfiguration.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 43
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TalesOfBeedleBard.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 44
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.AdvancedRuneTranslation.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 126
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.AHistoryOfMagic.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 127
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.UnfoggingTheFuture.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 128
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.AncientRunesMadeEasy.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 129
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MagicalTheory.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 130
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SecretsOfTheDarkestArt.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 131
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TheLadyOfTheLake.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 132
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.LivingWithLegilimens.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 133
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SpellsAndEnchantmentsForTheHumanSpecies.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 134
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.1000MagicalHerbsAndFungi.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 135
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MagicalWaterPlantsOfTheMediterranean.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 136
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.QuidditchThroughTheAges.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 137
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.ArmandoDippetMasterOrMoron.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 138
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TheWitchingHour.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 139
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.FromTheEarthToTheMoon.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 140
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.GilderoyLockhartsGuideToHouseholdPests.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 141
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.PalmistryGuide.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 142
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MudbloodsAndHowToSpotThem.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 143
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TheFlapOfTheCape.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 144
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.WhenMugglesAttack.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 145
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MagicalMe.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 146
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

###################
#   Ingredients   #
###################

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BundleOfFluxweed.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 46
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Gillyweed.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 47
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.CupOfSalt.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 48
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.CupOfSugar.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 49
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BundleOfHair.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 50
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.DemiguiseHair.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 51
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Eyeball.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 52
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.ToadBrain.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 53
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.JarOfLeeches.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 54
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BonePowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 55
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BlackPowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 56
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.GreenPowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 57
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.RedPowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 58
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.YellowPowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 59
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BluePowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 60
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.PearlDust.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 61
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.VialOfPuke.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 62
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.DragonBlood.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 63
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.DragonScale.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 64
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.PixieWings.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 149
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.RatTail.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 150
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TrollToe.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 151
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.TrollFat.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 158
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MurtlapTentacle.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 152
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.FlobberwormMucus.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 153
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.AcromantulaVenom.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 154
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper


############
#   Junk   #
############

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Flask.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 65
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Vial.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 66
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.String.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 67
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.LinnenCloth.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 68
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Parchment.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 69
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Remembrall.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 70
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.GreenMagicGem.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 72
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.BlueMagicGem.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 73
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.RedMagicGem.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 74
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SilverMug.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 75
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Silverware.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 76
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SilverCandlestick.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 77
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Scissors.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 78
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SelfShufflingPlayingCards.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 120
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.AntiCheatingQuill.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 121
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.SpellCheckingQuill.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 122
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.QuickQuotesQuill.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 123
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.CrystalBall.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 124
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.FlooPowder.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 125
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Bludger.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 147
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.Quaffle.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 148
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper


############
#   Misc   #
############

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.HogwartsLetter.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 79
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.HogwartsSupplies.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 80
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.HogwartsTicket.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 81
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

###############
#   Secrets   #
###############

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousCoin.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 82
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousPlans.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 83
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousPotato.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 84
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousRing.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 85
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousLetter.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 87
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper

execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] store result score @p[tag=activePlayer] InvItemCount run data get entity @s ArmorItems[3].components."minecraft:custom_data"."invItem.MysteriousCoconut.count"
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run scoreboard players set @p[tag=activePlayer] InvItemID 155
execute if entity @p[tag=activePlayer,scores={invPerfCheck=..6}] as @p[tag=activePlayer,scores={InvItemCount=1..}] run function hp:inventory/draw_inventory_item_wrapper
