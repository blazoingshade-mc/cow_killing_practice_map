# Cow Killing Practice Map

MCSR practice map for cow killing. Configure settings via the barrel GUI, then start practice.

## Setup

1. Activate the virtual environment and run the generator:
   ```
   .\venv\Scripts\activate
   python generate_world.py
   ```

2. Copy the `Cow Killing Practice` folder into:
   ```
   MultiMC\instances\Practice Maps\.minecraft\saves\
   ```

3. Launch the Practice Maps instance and create/load the world.

## Usage

- **Barrel GUI**: Open the barrel in the lobby to configure:
  - **Arena**: Plains (flat), Forest, or Acacia
  - **Cow count**: Use -/+ buttons (default 3)
  - **START**: Begin practice

- **During practice**: Kill all cows. Timer stops when the last one dies. You're returned to the lobby after a short delay.

- **Return to lobby**: `/trigger cp.reset` or wait for auto-return after finishing.

- **Loadout**: Edit `datapack/CowPrac/data/cowprac/functions/loadout/load.mcfunction` to add items (e.g. stone sword, food). Add `/give @s minecraft:item_name count` commands.

## Customization

- **Arenas**: Edit `arena/plains.mcfunction`, `arena/forest.mcfunction`, `arena/acacia.mcfunction` to change terrain.
- **Loadout**: Edit `loadout/load.mcfunction` to set default items.
- **Lobby**: Edit `setup/lobby.mcfunction` to change the lobby layout.
