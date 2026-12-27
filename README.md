<div align="center">
    <img align="center" src="_pagedata/be_engine_2.png">
    <br><br>
    <pre>P O W E R - U P   T H E   S I M P L I C I T Y</pre>
    <br><br>
</div>
 
 
# 📖 Quick Start
* [About](#about)
* [Philosophy](#philosophy)
* [Goals](#goals)
* [Features](#features)
* [Architecture](#architecture)
* [Requirements](#requirements)
* [Installation](#installation)
* [Usage](#usage)
* [Configuration](#configuration)
* [License](#license)
 
<br><br>
 
<a id="about"></a>
# ☕ About
Bizarre Engine 2 is a general purpose framework for GameMaker, written in GML. It takes care of the systems that almost every game needs (timing, transitions, audio, subtitles, display and files), so you can spend your time on the game itself.
 
**Current version:** v1.1 ([changelog](CHANGELOG.md))
 
<br>
 
<a id="philosophy"></a>
# 💡 Philosophy
 
> *"Power-up the simplicity."*
 
A framework should give you more power without giving you more work. Bizarre Engine 2 starts with a single function call, and its functions are meant to be read and understood without digging through layers of code.
 
<br>
 
<a id="goals"></a>
# 🎯 Goals
- **Simple setup:** one call to `be_init` and everything is running.
- **Modular:** each system lives in its own controller object.
- **Frame rate independence:** delta time and a fixed timestep are part of the base.
- **Readable:** consistent naming and documented functions.
- **Extensible:** you can build your own engine on top of it.
 
<br>
 
<a id="features"></a>
# ✨ Features
Core:
- Delta time
- Fixed timestep queue with pause, tickrate and interpolation
- Display modes, frame rate control and debug data
- Exception handler and error reporting
 
Presentation:
- Screen transitions
- Audio fades and crossfades using animation curves
- Subtitles with effects, record and closed captions
- Text and sprite shadows, menus, parallax, rainbow and scanlines
 
Utilities:
- INI and JSON files
- Sprite and audio importing
- Struct merging and logging
 
<br>
 
<a id="architecture"></a>
# 🧠 Architecture
`be_init` creates a set of persistent controller instances that stay alive across rooms:
 
| Controller | Object | Responsibility |
|---|---|---|
| `BE_GENERAL` | `obj_be_general_controller` | Debug data and exception handler. |
| `BE_DELTA_TIME` | `obj_be_delta_time` | Updates `BE_DELTA` every frame. |
| `BE_TIMESTEP` | `obj_be_timestep` | Runs queued functions at a fixed tickrate. |
| `BE_TRANSITION` | `obj_be_transition` | Updates and draws screen transitions. |
| `BE_AUDIO` | `obj_be_audio` | Processes audio transitions. |
| `BE_SUBTITLE` | `obj_be_subtitle` | Manages and draws subtitles. |
 
### Timing model
- **`BE_DELTA`** is a multiplier relative to the base FPS: `1` at 60 FPS, `2` at 30 FPS. Use it for movement and animations.
- **`BE_TIMESTEP`** runs your functions at a constant rate, no matter the frame rate. Use it for physics and game logic. It runs up to 5 steps per frame by default.
 
### Naming
Functions use the `be_` prefix, objects `obj_be_` and sprites `spr_be_`.
 
<br>
 
<a id="requirements"></a>
# ⚙ Requirements
- GameMaker `2026.1.1.34` or above
 
No external dependencies.
 
<br>
 
<a id="installation"></a>
# 💾 Installation
 
### As a package (recommended for existing projects)
1. Open the [releases](../../releases) and download `BizarreEngine2.yymps`.
2. Open your project in GameMaker.
3. Go to __Tools__ > __Import local package__.
4. Select the file, choose the `Bizarre Engine 2` folder, add all contents and import.
5. Follow the `setup guide` note.
 
### As a project (recommended as a starting point)
1. Open the [releases](../../releases) and download `Source code (zip)`.
2. Extract the content of the `source code` folder into a new project folder.
3. Open the project in GameMaker.
 
<br>
 
<a id="usage"></a>
# 🎮 Usage
 
Add this to the **Creation Code** of your first room:
 
```gml
be_init();
```
 
### Transitions
```gml
be_transition_play(TRANSITION_STYLE.DISAPPEAR, TRANSITION_STATE.START, 0.05);
```
 
### Subtitles
```gml
BE_SUBTITLE.add_line("<cc>door opens</cc> Hello!", "Alex");
```
 
### Fixed timestep
```gml
// Create event
BE_TIMESTEP.queue_add(id, function() {
    x += 2;
});
 
// Destroy event
BE_TIMESTEP.queue_delete(id);
```
 
### Debug data
```gml
// Create event
be_display_set_data(DISPLAY_DATA_MODE.FPS);
 
// Draw GUI event
be_display_draw_data_ui(8, 8);
```
 
<br>
 
<a id="configuration"></a>
# 🛠️ Configuration
Engine settings are in the `be_config` script:
 
| Macro | Default | Description |
|---|---|---|
| `BE_DEBUG_LEVEL` | `DISPLAY_DATA_MODE.NONE` | Debug data shown on screen. |
| `BE_SHOW_EXCEPTION_FULL` | `true` | Detailed error messages. |
| `BE_USE_DELTA_TIME` | `true` | If `false`, `BE_DELTA` is always `1`. |
| `BE_MAX_FPS` | `0` | Target FPS, `0` uses the display refresh rate. |
| `BE_PROJECT_BASE_FPS` | `60` | Base FPS for delta time and timestep. |
| `BE_CUSTOM_ENGINE` | `false` | Enable to brand your own engine based on BE2. |
 
With `BE_CUSTOM_ENGINE` enabled you can also set its name, version and support link.
 
> ⚠ Due to possible copyright infringements involving some assets in previous versions, we highly recommend using v1.1 as your base.
 
<br>
 
<a id="license"></a>
# 📄 License
Bizarre Engine 2 is open source under the [MIT License](LICENSE).
> If you build something based on Bizarre Engine 2, a "Based on Bizarre Engine 2" credit is appreciated ♥.
 
<br>
 
Need help? Visit [this section](https://lightning-coffee-games.github.io/#blog).
 
<div align="center">
    <br><br>
    <h4>With ❤ Bruno</h4>
</div>
<br>
