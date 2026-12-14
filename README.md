# Apphy 

A small 2D pixel-art platformer game built using **Godot Engine 4.7**.

In Apphy, you play as a little pink character who explores a brick-walled level, collects apples, and tries to avoid dangerous snails. Jump across platforms, defeat enemies by landing on them, and collect all the apples to complete your adventure!

## About the Game

Apphy is a simple platformer where timing and movement are important. Your main goal is to collect all the apples scattered throughout the level while avoiding the snails that move around the platforms.

Be careful! Touching a snail from the side will make your character die and restart the level. However, you can defeat a snail by jumping directly on top of it.

## Features

- Smooth player movement with running, jumping, and falling animations.
- Collectible apples with a live score display.
- Snail enemies that patrol the platforms and turn around when they reach walls.
- Ability to defeat snails by jumping on them.
- Sound effects for jumping, collecting apples, and dying.
- Death animation with an automatic level restart.
- Level designed using Godot's TileMap system.

## Controls

| Key | Action |
|---|---|
| Left Arrow | Move left |
| Right Arrow | Move right |
| Space | Jump |
| Enter | Jump |

## How to Play

1. Move around the level using the left and right arrow keys.
2. Jump across platforms and collect as many apples as possible.
3. Watch out for the snails moving around the level.
4. Jump on top of a snail to defeat it.
5. Avoid touching snails from the side, or you will have to restart.
6. Try to collect every apple!

## Getting Started

Want to try the game on your computer? Follow these steps.

### Requirements

- Godot Engine 4.7 (Standard version, not .NET).

### Installation

1. Clone this repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
   ```

2. Open Godot Engine.
3. Click **Import** and select the `project.godot` file from the downloaded project folder.
4. Wait for the project to load.
5. Press **F5** to run the game.

That's it! You're ready to play Apphy.

## Play Online

An online version of the game may be available in the future.

- **itch.io:** Coming soon.
- **Downloads:** Check the Releases section of this repository.

## Project Structure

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

## How the Game Works

Here is a quick overview of what the main scripts do:

- **main.gd:** Manages the game score, updates the score display, and restarts the level when the player dies.
- **player.gd:** Handles player movement, jumping, animations, and the death state.
- **snail.gd:** Controls snail movement, makes enemies turn around at walls, and handles player collisions.
- **apple.gd:** Handles apple collection, plays the collection animation and sound, and updates the game score.

## Built With

- [Godot Engine 4.7](https://godotengine.org/)
- GDScript
- Pixel-art assets

## Credits

A big thank you to the original creators of the assets used in this project.

Asset credits and licence information will be added below:

- **Character Sprites (Pink Man):** Creator and source link.
- **Snail Sprites:** Creator and source link.
- **Terrain Tiles (16x16):** Creator and source link.
- **Apple Sprites:** Creator and source link.
- **Sound Effects and Music:** Creator and source link.
- **Square-Black Font:** Creator and source link.

Please check the original asset licences before redistributing or publishing the game.

## Author

**Khaja Ameen Uddin**

Built with curiosity, creativity, and a love for game development.

## Licence

The code licence will be added here.

Please note that third-party assets may have their own licences and usage restrictions.
