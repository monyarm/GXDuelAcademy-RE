#include "global.h"
#include "audio_ids.h"
#include "flags.h"
#include "game/map.h"
#include "game/save.h"
#include "structs/IslandArea.h"

void PlaySfx(enum Sound sound);
void ScrollMapToCursor(void);
void MoveMapCursor(void);
void DrawNewMapColumns(void);
void MoveMapPins(void);
void RunMapAreaName(void);
u32 IsKonamiCodeEntered(void);
u16 GetFlag(enum Flag flag);
void ShowMapCursor(u16 shown);
void ShowMapPins(u16 show);

/* moves the cursor between the areas until one is entered, a mail comes or the PDA is opened */
s32 ChooseMapArea(void) {
    if (SysState.keys_pressed & (KEY_UP | KEY_DOWN | KEY_LEFT | KEY_RIGHT) && MapCursor.frames == 0) {
        s32 way = -1;
        s32 next;

        if (SysState.keys_pressed & KEY_UP) way = 0;
        if (SysState.keys_pressed & KEY_DOWN) way = 1;
        if (SysState.keys_pressed & KEY_LEFT) way = 2;
        if (SysState.keys_pressed & KEY_RIGHT) way = 3;
        if (way != -1 && (next = MapCursor.next_areas[way]) != -1) {
            s32 x, y;

            MapCursor.from_area = MapCursor.area;
            MapCursor.to_area = next;
            MapCursor.area = -1;
            x = island_areas[MapCursor.to_area].pin_x - island_areas[MapCursor.from_area].pin_x;
            y = island_areas[MapCursor.to_area].pin_y - island_areas[MapCursor.from_area].pin_y;
            MapCursor.frames = Div(Sqrt(x * x + y * y) * 30, 60);
            if (MapCursor.frames != 0) {
                while (Div(x, MapCursor.frames) * (SAVE_ANIMATION_SPEED + 1) >= 8) MapCursor.frames++;
            }
            MapCursor.frames_left = MapCursor.frames;
            PlaySfx(SOUND_CURSOR);
        }
    }
    ScrollMapToCursor();
    MoveMapCursor();
    DrawNewMapColumns();
    MoveMapPins();
    RunMapAreaName();
    if (MapScreen.mail_event) {
        SysState.mail_waiting = 1;
        SysState.mail = MapScreen.new_mail.mail;
        SysState.mail_character = MapScreen.new_mail.character;
        SysState.mail_room = MapScreen.new_mail.room;
        NEXT_MAP_STEP(MAP_STEP_NEW_MAIL);
        return 1;
    }
    if (SysState.keys_pressed & KEY_A) {
        if (IsKonamiCodeEntered() && GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1) {
            PlaySfx(SOUND_CONFIRM);
            MapScreen.menu_frame = 0;
            NEXT_MAP_STEP(MAP_STEP_ENDING);
            return 1;
        }
        if (MapCursor.area != -1) {
            ShowMapCursor(0);
            ShowMapPins(0);
            PlaySfx(SOUND_CONFIRM);
            MapScreen.menu_frame = 0;
            NEXT_MAP_STEP(MAP_STEP_AREA_MENU);
            return 1;
        }
    }
    if (SysState.keys_pressed & KEY_START) {
        PlaySfx(SOUND_CONFIRM);
        NEXT_MAP_STEP(MAP_STEP_PDA);
        return 1;
    }
    return 0;
}
