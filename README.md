# Godot 3D Project Template

A clean, modular 3D game architecture template designed and optimized for Godot 4.

## 📁 Directory Structure

```text
res://
├── assets/                  # Raw and imported audio/visual assets
│   ├── audio/
│   │   ├── music/           # Background music, ambient tracks (.ogg, .mp3)
│   │   └── sfx/             # Sound effects, UI audio (.wav, .ogg)
│   ├── fonts/               # Interface and in-game fonts (.ttf, .otf)
│   ├── materials/           # 3D surface materials (.tres, .mat)
│   ├── models/              # Exported 3D models and animations (.gltf, .glb, .obj)
│   ├── shaders/             # Visual effects and post-processing (.gdshader)
│   └── textures/            # Textures and UI graphics (.png, .jpg)
├── resources/               # Custom data structures and resources (.tres)
├── scenes/                  # Scene files (.tscn)
│   ├── maps/                # Levels and testing sandboxes (e.g., playground.tscn)
│   ├── player/              # Player scene, controller, and components
│   └── ui/                  # User interface scenes (menus, panels)
└── scripts/                 # Global systems, managers, and utility code (.gd)
