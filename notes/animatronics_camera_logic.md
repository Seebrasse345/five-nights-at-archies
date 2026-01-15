# Animatronics, Cameras, and Sprites

This project tracks animatronic positions via globals and renders camera sprites
based on those positions. Camera buttons should only switch the active camera;
they should not set sprites directly.

## Core flow
- Animatronic positions live in `global.*_position` and are advanced in
  `objects/oNightManager/Step_0.gml` via `move_animatronic()`.
- Camera feeds are selected by `scripts/scr_camera_helper.gml`:
  - `get_camera_sprite(camera_id)` returns the correct sprite for the current
    camera based on animatronic positions.
  - `switch_camera(camera_id)` updates `global.current_camera` and assigns the
    sprite to `oC_CamScreen`.
  - `update_current_camera()` re-evaluates the sprite when animatronics move.

## Animatronic paths
Defined in `scripts/scr_game_constants.gml`:
- Archie: CAM1 -> CAM2 -> CAM3 -> CAM4 -> LEFT_DOOR -> OFFICE
- Swifty: CAM5 -> CAM6 -> CAM7 -> CAM8A -> RIGHT_DOOR -> OFFICE
- Greeny: CAM8B -> CAM9 -> CAM3 -> LEFT_DOOR -> OFFICE

## Shared-position safety
- Only cameras with combined sprites allow multiple animatronics to share a spot:
  - CAM2 (Benjamin) and CAM3 (Dempseys).
- All other positions block overlap so you never get invisible animatronics (e.g., left door).
- The left door enforces exclusivity: if Archie and Greeny collide, one is pushed back to their prior camera.

## Camera sprite mapping
`scripts/scr_camera_helper.gml` is the single source of truth. Each camera
returns a specific sprite based on who is present. Examples:
- CAM1: `sR_Front_Door_Archie` vs `sR_Front_Door_No`
- CAM2: `sR_BenjaminHuntsman_Archie`, `sR_BenjaminHuntsman_Swifty`,
  `sR_BenjaminHuntsman_ArchieSwifty`
- CAM3: `sR_Dempseys_Archie`, `sR_Dempseys_Greeny`,
  `sR_Dempseys_ArchieGreeny`
- CAM4: `sR_Staircase_Archie` vs `sR_Staircase_No`

## Camera button mapping (UI to internal camera)
The camera buttons in the room map to internal CAM ids by background sprite:
- `oC_Cam1_Button_*` -> CAM1_FRONT_DOOR (Front Door)
- `oC_Cam2_Button_*` -> CAM2_BENJAMIN (Benjamin Huntsman)
- `oC_Cam3_Button_*` -> CAM3_DEMPSEYS (Dempseys)
- `oC_Cam4_Button_No` -> CAM7_MATTHEW_DIM (Matthew Dimension)
- `oC_Cam5_Button_No` -> CAM6_WESLEY_KITCHEN (Wesley Kitchen)
- `oC_Cam6_Button_No` -> CAM5_COWLI_ROAD (Cowli Road)
- `oC_Cam7_Button_No` -> CAM8A_SWIFTY_VENT (Swifty Vent)
- `oC_Cam8a_Button_*` -> CAM4_STAIRCASE (Staircase)
- `oC_Cam8b_Button_No` -> CAM10_LAUNDRY (Laundry Room)
- `oC_Cam9_Button_No` -> CAM9_URZIKSTAN (Urzikstan)
- `oC_Cam10_Button_No` -> CAM8B_BACKROOMS (Backrooms)

## Door/office visuals
- Left door visuals are handled by `objects/oArchieDoor/Step_0.gml` using:
  - `sprites/sR_ArchieDoor/sR_ArchieDoor.yy` when Archie is at LEFT_DOOR
  - `sprites/sR_GreenyDoor/sR_GreenyDoor.yy` when Greeny is at LEFT_DOOR
- Right door visuals use `objects/oSwiftyDoor/Step_0.gml` and a tinted
  `sprites/sR_ArchieDoor/sR_ArchieDoor.yy` placeholder for Swifty.

If you want unique Swifty door art, add a dedicated sprite and update
`objects/oSwiftyDoor/oSwiftyDoor.yy` to use it.

## AI scaling (FNAF-style)
- Base night values live in `scripts/scr_game_constants.gml` (`global.night_settings`).
- Current base values (Archie/Swifty/Greeny): 3/3/3, 4/4/4, 5/5/5, 7/8/8, 8/9/10, 13/13/15, 20/20/20.
- Hourly increases are applied in `objects/oNightManager/Step_0.gml`:
  - 2 AM: Archie +1
  - 3 AM: Archie/Swifty/Greeny +1
  - 4 AM: Archie/Swifty/Greeny +1
- Movement chance is 5% per AI level via `roll_ai_move()` in
  `scripts/scr_game_constants.gml`.

## Behavior differences
- Archie: standard movement pacing.
- Swifty: faster base interval, slows while the camera is up, and fully stalls while CAM8A (vent) is open.
- Greeny: slower base interval and tends to linger at Dempseys.
- All animatronics apply a retreat cooldown after leaving a closed door.
- Retreats from doors send animatronics to a random earlier position on their path.

## Adding a new animatronic
1) Add an enum entry in `scripts/scr_game_constants.gml`.
2) Define a movement path array (`global.<name>_path`).
3) Track its position and AI values in `objects/oNightManager/Create_0.gml`.
4) Add sprite selection logic in `scripts/scr_camera_helper.gml`.
5) Update `objects/oNightManager/Step_0.gml` for movement and door logic.
