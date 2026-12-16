# Gaming OS 1.0 — Interface and theme specification

## Desktop concept
Gaming OS combines a Windows XP-inspired desktop identity with the interface decisions selected for this project. This is a design reference, not a claim that the system runs Windows XP.

## Shell components
1. **Desktop:** classic icon-based desktop with an uncluttered workspace.
2. **Start menu:** Windows 7-style menu with app search, pinned games, recent apps, and power/session controls.
3. **Tile launcher:** optional Windows 8/8.1-inspired full-screen colorful tile view for games and launchers.
4. **Taskbar:** custom translucent Aero-inspired panel with Start control, pinned apps, running-app indicators, system tray, clock, and notifications.
5. **Window theme:** classic XP-like title bars and clear controls, with readable typography and consistent focus states.

## Theme choices
### Classic XP-inspired palettes
- **Luna Blue (default):** blue title bars and panel, bright blue active states, green Start accent.
- **Silver:** silver/graphite surfaces with blue selection accents.
- **Olive:** olive-green surfaces with warm neutral highlights.

### Workstation cyberpunk profiles
#### S30 Blue Cyberpunk — Kenari
- Primary accents: electric blue and cyan.
- Secondary accents: restrained green and RGB details.
- Boot artwork: blue/cyan ThinkStation S30 neon-city design.
- Desktop/taskbar: blue-tinted translucent panel.
- Device identity: Lenovo ThinkStation S30.

#### P710 Pink Cyberpunk — Mommy
- Primary accents: vivid pink and magenta.
- Secondary accents: cyan/purple and panoramic RGB details.
- Boot artwork: pink/magenta ThinkStation P710 neon-city design.
- Desktop/taskbar: pink/magenta-tinted translucent panel.
- Device identity: Lenovo ThinkStation P710.

## Suggested desktop implementation
Use KDE Plasma as the customization platform because its panels, menus, widgets, color schemes, and desktop layouts are configurable. This repository currently contains the specification; a complete Plasma theme and boot splash still need to be authored and tested.

## Accessibility and usability
- Maintain readable text contrast over translucent panels.
- Provide a high-contrast fallback.
- Never rely on color alone for status.
- Keep keyboard navigation available.
- Provide a reduced-animation setting.

## Artwork and trademark guidance
Use original neon-city artwork created for Gaming OS. The concept screenshots supplied for planning may guide color, layout, and mood, but do not redistribute third-party game logos, character art, or other copyrighted franchise assets as part of the operating system. Lenovo and ThinkStation names are used only to identify the target hardware; do not imply Lenovo endorsement.


## Artwork and trademark guidance
Use original neon-city artwork created for Gaming OS. The concept screenshots supplied for planning may guide color, layout, and mood, but do not redistribute third-party game logos, character art, or other copyrighted franchise assets as part of the operating system. Lenovo and ThinkStation names are used only to identify the target hardware; do not imply Lenovo endorsement.
