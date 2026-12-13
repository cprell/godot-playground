# Progress

## 09.12.2026

### Done
- Setup project
- Setup VSCode as external IDE
- Setup version control
- Added empty scenes
- Added water tilemap
- Changed project configuration to make pixels look better
- Flooded first scene with rudimentary water tiles
- Added rudimentary sand tilemap
- Added some props 
- Added rudimentary player character sprite + collision
- Added rudimentary movement
- Added global quality of life script for exiting debug game menu via ESC

### TODO/FIX:
- ~~Water needs to have a collider too~~ 
- Add some simple music ✔️
- Figure out what to actually build, maybe something with fishing ✔️

![image](day001.png)

## 10.12.2026


### Done
- Added simple music
- Implemented global screenshot script
- Auto-deployment to Github Pages
- Fix looped music on web, kinda
- ESC/Screenshot is deactivated on web deployment

### TODO/FIX/PLANS:
- ~~Re-Do Tileset correctly, add correct collision to Sand tiles~~
- Make Escape key work only when starting it locally ✔️
- ~~Volume Slider~~
- Pause Menu
- Add another location (maybe indoors?) where the other music plays. Try a transition
- Also try to make it dynamic, so only one track is used. Can I use EQs with the Godot audio engine?

![image](day002.png)

## 13.12.2026

### Done
- Revert tilemap change for now ✔️
### TODO/FIX/PLANS
- Add another tileset, which will not be rendered but handles collision. Better than letting sand tiles handle collision, which would make them unusable in combination with grass tiles etc.
- Set volume simply in a simple GUI element for now