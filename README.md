Adventure
A small 2D pixel-art platformer made with Godot 4.7. Run, jump, collect apples and stay away from the snails!
> Add a screenshot or GIF of your game here, for example: `![Gameplay](screenshots/gameplay.png)`
About the game
You play as a little pink character in a brick-walled level. Your goal is to collect all the apples while dodging the snails that patrol the floor. You can defeat a snail by jumping on top of it, but if you touch it from the side, you die and the level restarts.
Features
Smooth platformer movement with running, jumping and falling animations
Apples to collect, with a live score shown on screen
Patrolling snail enemies that turn around at walls
Stomp on a snail to defeat it
Sound effects for jumping, collecting apples and dying
Death animation and quick level restart
Level built with Godot's TileMap system
Controls
Key	Action
Left / Right arrow	Move
Space (or Enter)	Jump
How to play
Walk and jump across the platforms.
Collect every apple to raise your score.
Jump on top of snails to defeat them.
Do not touch a snail from the side, or you will die.
Run the project
Install Godot 4.7 (the standard version, not .NET).
Download or clone this repository.
Open Godot, click Import, and choose the `project.godot` file.
Press F5 to play.
```
git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
```
Play online
itch.io: add your game page link here
Downloads: see the Releases section of this repository
Project structure
```
scenes/          Main scene, player, snail, apple and the levels folder
scripts/         Game scripts
asset/           Images, sounds and fonts
```
How the main parts work:
`main.gd` keeps the score, updates the score label, and restarts the level when the player dies.
`player.gd` handles movement, jumping, animations and the death state.
`snail.gd` moves the snail, turns it around at walls, and sends a signal when it hits the player.
`apple.gd` plays a sound and animation, then tells `main.gd` that it was collected.
Built with
Godot Engine 4.7 and GDScript
Credits
Add the names of the asset creators and their licences here. Check the licence of each pack before publishing.
Character sprites (Pink Man): creator and link
Snail sprites: creator and link
Terrain tiles (16x16): creator and link
Apple and collectible sprites: creator and link
Sound effects and music: creator and link
Font (Square-Black): creator and link
Author
Made by Hamza.
Licence
Add your licence here, for example MIT for the code. Keep the licences of the assets you used.
