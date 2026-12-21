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

![image](001.png)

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
- ~~Pause Menu~~ 
- ~~Add another location (maybe indoors?) where the other music plays. Try a transition~~
- ~~Also try to make it dynamic, so only one track is used. Can I use EQs with the Godot audio engine? (for now not needed)~~

![image](002.png)

## 13.12.2026

### Done
- Revert tilemap change for now ✔️

### TODO/FIX/PLANS
- Add another tileset, which will not be rendered but handles collision. Better than letting sand tiles handle collision, which would make them unusable in combination with grass tiles etc. ✔️
- ~~Set volume simply in a simple GUI element for now~~

## 15.12.2026

### Done
- Learned a bit about shaders and implemented one in the test scene
- took a simple CRT shader from godotshaders.com 
- Implemented pause (Ctrl+O)
- Implemented pause window
- added stupid unpause :D

### TODO/PLANS
- Implement some of the (hopefully) smaller stuff mentioned above (pause, volume, ...) ✔️
- Pause Menu opened by pressing Ctrl+O ✔️
- Add volume settings to pause menu ✔️
- ~~Enable music slowdown for 5 seconds after inputting a correct sequence (maybe something like left, left, left, left, right, right, right, right)~~

![image](003.png)

## 16.12.2026

### Done
- Added a simple tileset that is just used for water collision
- Adjusted test scene
- Added Camera2D to follow player around
- Added second scene
- Added teleport functionality 
- Added an extremly obvious hidden secret
- Added restart button (gotta find the secret first)
- Refactored player
- Refactored main scene, how we load scenes etc.
- Added lousy volume slider for music, music now plays in pause menu

![image](004.png)

## 18.12.2026

### Done
- Added fade to black tween

### TODO/PLANS
- Implement a "use" button ✔️
- Create sign sprite ✔️
- Press "use" on a sign (first: print something) ✔️
- make a GUI textbox ✔️
- Press "use" on sign to see textbox ✔️

![image](005.png)

## 20.12.2026

### Done
- Lots of pixelart practice, see [here](/progress/pixelart/PIXELPROGRESS.md)

## 21.12.2026

### Done
- Changed tileset to 16x16 (not the secret area)
- I learned that I should somehow save my tileset configuration so that I can reuse it without having to import it in every scene (save as individual tile sets for maximum flexibility without having to set them up one by one)

### Plans
- Try implementing a sound effect (secret area maybe)
- Try implementing dynamic audio (when teleporting to area the song becomes muffled e.g)

![image](006.png)