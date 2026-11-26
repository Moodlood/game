# SantientPHP 2D Game Framework — Phase Six (`v0.4.1`)

## Animation, Audio & Input Framework

- **Animation (`framework/anim/`)**:
  - `anim_state_machine.sph`: `SpAnimController` with variable frame rects/durations, `Once`/`Loop`/`PingPong` modes, parameter-driven transitions (`bool`/`i32`/`f32`), crossfade blend weight metadata, sync-group phase preservation, and frame-triggered `SP_EV_ANIM_EVENT` emission.
  - `skeleton2d.sph`: `SpSkeleton2D` forward-kinematics 2D bone hierarchy extension.
- **Audio (`framework/audio/`)**:
  - `mixer.sph`: General-purpose lock-free WinMM PCM software mixer (`SpAudioMixer`) with a 256-slot SPSC command ring buffer, pre-allocated 32-voice pool, 4x2048 stereo `WAVEHDR` ring (`waveOutOpen`/`waveOutWrite`/`waveOutReset`/`waveOutClose`), `Master`/`Music`/`SFX`/`UI` buses, stereo panning (`-1..+1`), linear-interpolated pitch resampling, fade-in/out envelopes, and 2D positional attenuation/panning.
- **Input (`framework/input/`)**:
  - `gamepad.sph`: WinMM `joyGetPosEx` controller polling (pads `0..3`) with deadzone filtering and normalized axes/triggers.
  - `input_system.sph`: `SpInputSystem` with named action IDs, multi-bindings (`Key`/`MouseBtn`/`GamepadBtn`/`GamepadAxis`), runtime remapping, `.spinput` binary profile serialization, `is_down`/`just_pressed`/`just_released`/`axis_value`, and `SP_EV_INPUT_ACTION` event emission.

