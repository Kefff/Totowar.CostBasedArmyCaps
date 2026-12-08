# TotoWar: Army Caps

`TotoWar: Army Caps` is a mod that caps player and AI campaign armies using an additional resource called `Army Supplies`, similar to the budget in skirmish battles.  
In addition to its normal price, each unit has an `Army Supplies` cost, which is deducted from the army's available `Army Supplies`.  
Thanks to this system, the mod **prevents elite doomstacks** and **keeps low-tier units relevant during the late game**.  
It also affects AI army compositions and tends to produce **more diversified AI armies**.

## Inspiration
This mod is heavily inspired by other great mods (and their derivatives) that add restrictions and lore-friendly caps to improve army compositions:
- Jadawin's [Cost-based Army Caps](https://steamcommunity.com/sharedfiles/filedetails/?id=1723390103)
- DrunkFlamingo's [Tabletop Caps](https://steamcommunity.com/sharedfiles/filedetails/?id=2789896406)

However, I did not find any mod that fully addressed my issues with the game, notably the bonkers AI army compositions and every army being a 20-unit stack.  
I tried to address these problems in this mod.

## `Army Supplies` budget
Each unit has an `Army Supplies` cost, which is the same as in skirmish battles.  
The `Army Supplies` cost of lords and heroes never changes. Mounts, abilities, and spells have no impact on it.  

Like in skirmish battles, by default, player and AI armies have an initial budget of 12400 `Army Supplies`.  
By default, player and AI lords gain 50 `Army Supplies` each time they level up.  
This roughly allows the recruitment of two more elite units at level 50 compared to a level 1 lord.  

## Restrictions applied to player armies
The mod only adds one restriction for the player: if the `Army Supplies` of one of your armies are depleted, the army cannot move.  
To be able to move again, you can remove heroes, disband units, or transfer them to another army.  
This also applies to spawned armies, such as the Lizardmen full dinosaur rite army. They will not be able to move if they exceed the budget `Army Supplies` when spawning.

## Restrictions applied to AI armies
By default, AI armies have the same `Army Supplies` budget as the player.  
The mod has no impact on an AI army as long as its `Army Supplies` budget is not exceeded.  
The budget is checked when an AI army is created, recruits units, or ends its turn. When it is exceeded, the following occurs:

A target army size (between `13` and `20`) and a maximum amount of each unit category are randomly generated for the army:
- Maximum amount of cavalry and monsters (up to `50%` by default)
- Maximum amount of heroes (up to `15%` by default)
- Maximum amount of melee infantry (up to `75%` by default)
- Maximum amount of ranged infantry (up to `50%` by default)
- Maximum amount of war machines (up to `20%` by default)

If the faction does not have access to some unit categories, the maximum amount of other unit categories is increased, up to a maximum of `75%`.  
Each AI army has different randomly generated target values.

This determines how the mod chooses to remove units from the army to match the available `Army Supplies` budget, which makes AI army compositions more varied.  
Armies with a lower target size will tend to include elite troops, while armies with a higher target size will tend to include more lower-tier units.
Some armies will tend to include more war machines than others, some will tend to include more ranged units than other.

However, keep in mind that **the mod does not influence which units the AI decides to recruit**.  
It only removes heroes and units in an attempt to match the `Army Supplies` budget, target army size, and to ensure units of different types stay under their maximum amount.  
When several units or heroes could be removed with the same result, **the units with the least experience and the heroes with the lowest rank are removed first**, so that AI armies keep their veterans.  
The AI faction is reimbursed for the cost of the disbanded units.

The mod only lowers the priority the AI gives to recruiting units in its main army once it has `13` units (instead of `17` in the base game), so that the AI does not spend too much on armies whose units would then be disbanded.

### Armies created by scripts (invasions, endgame crises...)
Some AI armies are spawned fully formed by the game's scripts, such as invasions or endgame crises.  
These armies are meant to be a threat, so they do not get a random target composition: **their original composition is kept as their target**.  
When their `Army Supplies` budget is exceeded, as few units as possible are removed to fit them into their budget. Afterward, they can only recruit again the kind of units they lose.

## Impact on sieges and quest battles
Since army compositions are weaker than usual due to the mod restrictions, **sieges and quest battles are much more difficult**.  
This may force you to really siege settlements for some turns or use multiple armies for a frontal assault.  

If you struggle with quest battles, you can work around the restrictions by recruiting or transferring additional or better units to your army (which will prevent it from moving).  
Then, use the quest `Teleport` button to start the battle.  
Afterward, you can disband or transfer units back to another army to be able to move again.

## Using the mod with an ongoing campaign
While it is best to start a new campaign, you can still play an ongoing campaign with the mod activated.  
Bear in mind that you will have to adjust the composition of all your armies to match the `Army Supplies` budget to be able to move them.  
The composition of AI armies will be adjusted on the following turn.

Otherwise, you can disable restrictions in the mod's options (see the next section).

## Configuration
If you have installed Groove Wizard's [Mod Configuration Tool](https://steamcommunity.com/sharedfiles/filedetails/?id=2927955021), you can access options for customizing the mod's behavior in the game by clicking on the `cog` icon in the top left corner of the screen.  
You can choose to disable restrictions for the player or the AI, change the `Army Supplies` base budget, change the amount of `Army Supplies` gained per level, and adjust AI army target composition maximum percentages.

Global options shared by TotoWar mods are also available, mainly to help with bug reports:
- `Debug mode` (disabled by default): stores detailed debug logs. **It heavily impacts game performance**, only enable it when needed.
- `Reveal the whole map` (disabled by default): removes the fog of war from the whole campaign map to see every army and settlement. **It heavily impacts game performance**, only enable it when needed.
- `Number of log files` (`10` by default): number of log files kept (see the next section).

## Logs and bug reports
Logs are stored in the `totowar_logs.txt` file in your game folder.  
The logs of previous games are kept in the `totowar_logs_1.txt` (most recent), `totowar_logs_2.txt`... files. They are rotated each time a campaign is started or loaded, and the oldest one is deleted when the configured number of log files is reached.  
A change of the number of log files is applied the next time a campaign is loaded. Set it to `1` to only keep the logs of the current game.

If you encounter a bug, enable the `Debug mode` option, reproduce the problem, and attach the log file to your report.

## Multiplayer compatibility
**The mod is very likely not compatible with a multiplayer campaign**.  
It has not been developed with multiplayer in mind, nor has it been tested in a multiplayer campaign.

## Compatibility with other mods
The mod should be compatible with mods that add units, provided the added units have a skirmish battle price.  
Units without a valid price are not counted in `Army Supplies`, and a warning is written in the log file.

However, the mod will **conflict with mods that impose caps**, such as DrunkFlamingo's [Tabletop Caps](https://steamcommunity.com/sharedfiles/filedetails/?id=2789896406) or Wolfy's [Cost-based Army Caps](https://steamcommunity.com/sharedfiles/filedetails/?id=2843367951) (and their derivatives).  

Overhaul mods like Venris' [SFO: Grimhammer](https://steamcommunity.com/sharedfiles/filedetails/?id=2792731173) or [Radious Total War Mod](https://steamcommunity.com/sharedfiles/filedetails/?id=2791750313) **are very likely incompatible**.  
I have not made any test with them.

## Use of generative AI
I coded the entire mod without AI assistance up to a first complete playable version that worked well in single player, but did not yet match the vision I had.

The main difficulties I had were:

- It's my first Total War mod, so I'm not very familiar with the tools. Having TypeScript experience, the Lua language was easy to learn. But despite the hard work of the community, it is very hard to find solid information and best practices. Some people manage like to spend hours in the game's accessible code and data tables to reverse-engineer every little thing, but I don't.
- I'm too dumb to implement the algorithm I wanted for adjusting the composition of AI armies; the one I implemented by myself worked but was far too simple and lacked diversity.

As much as it pains me to say, we are in 2026 and AI can now code far better than me. So I then used AI to:

- greatly improve the algorithm that adjusts AI army compositions
- compile documentation from different websites and the game code, which allowed me to understand far better how the game works and what the best coding practices should be
- review my code and fix more than 40 issues (none prevented the mod from working in solo, but some prevented it from working in multiplayer)

In conclusion, without AI assistance, the mod would:

- have a very bare-bones composition adjustment for AI armies
- have less polished code and some bugs that I would not have been able to find or fix
- not have worked in multiplayer

## Links
[Github repository](https://github.com/Kefff/Totowar.CostBasedArmyCaps)