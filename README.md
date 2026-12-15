# Apphy

A small 2D game developed using Godot Engine 4.7.

Play as a small pink character and explore a level comprised of brick walls. Avoid slugs and gather apples to successfully complete Apphy – jump between platforms and jump on enemy slugs to overcome them.

About Apphy
Apphy is a basic platform game. The aim of the game is to gather all of the apples which are spread across a level. Be wary of slugs which also wander around on the platforms.
If you accidentally collide with a slug (from the sides) then your character will die and the level will be reloaded. However, you can kill slugs by jumping on to them.
## Features
Nice animated controls allowing you to run, jump and fall.
Collectable apples – with score tracking.
Enemy slugs which walk along platforms and reverse direction upon hitting a wall.
Ability to kill slugs by jumping on to them.

Sound effects for jumping, apple collection and character death.
Death animation – followed by automatic reloading of the current level.
Level created using Godots TileMap functionality.
## Controls
Left Arrow – Move left
Right Arrow – Move right
Space – Jump
Enter – Jump
## How to Play
Use the left and right arrow keys to navigate around a level.
Jump between platforms and gather as many apples as you can.
Avoid the slugs which wander around on the level.
Jump onto slugs to kill them.
Do not collide with slugs (from the sides) or you will need to reload the level.
Try to gather all of the apples.
## Getting Started
If you would like to play Apphy on your own computer then please follow the instructions below.
### Requirements

Godot Engine 4.7 (standard – not .NET).
### Installation
Clone this repo:
```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
```
Launch Godot Engine.
Click on ‘Import’ and then choose the ‘project.godot’ file (from within the downloaded project directory).

Allow the project to load.
Hit F5 to start playing the game.
You’re now all set to play Apphy!
## Play Online
Possibly in the future an online version of Apphy will also be made available.
itch.io – coming soon.
Downloads – See the ‘Releases’ tab on this repo to download Apphy.
Project Organisation
```text
Apphy/
├── scenes/
│   ├── Main scene
│   ├── Player scene
│   ├── Snail scene
│   ├── Apple scene
│   └── Levels/
├── scripts/
│   └── Game scripts
└── asset/
├── Images
├── Sounds
└── Fonts
```
How it works
Below is a summary of some key scripts:
main.gd – responsible for keeping track of and displaying the players score. Also reloads a level when the player dies.
player.gd – controls player actions (including jumping), as well as managing the players death.
snail.gd – controls slug enemy behaviour (including reversing direction when hitting a wall). Also deals with player interactions with slugs.
apple.gd – allows apples to be collected. An animation and sound effect are played when an apple is collected. Again, the players score is updated.
Tools Used
Godot Engine 4.7
GDScript
Pixel art graphics
Acknowledgements
I would like to thank those who originally produced the various assets used within this project.

Asset details and licence(s) will be provided below:

Pink Man character graphics – Name of creator and link to source.
Slug graphics – Name of creator and link to source.
16×16 ground tiles – Name of creator and link to source.
Apple graphics – Name of creator and link to source.
Game sounds and music – Name of creator and link to source.
Square Black Font – Name of creator and link to source.
Always check the licences associated with any external assets if you intend to re-distribute or publish your own version of this game.

Khaja Ameen Uddin

Developed with interest and imagination – and a passion for creating games!

## Licence

The code licence will be detailed here.

Note – external assets may be subject to their own licences and conditions relating to their use.
