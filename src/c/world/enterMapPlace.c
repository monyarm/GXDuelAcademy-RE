#include "global.h"
#include "event_ids.h"
#include "flags.h"
#include "game/map.h"
#include "game/save.h"
#include "structs/MapMenu.h"

void UpdateHeadChecksum(void);
void SlideOutMapMenuEntry(u32 index);
void RunMapAreaName(void);
void MoveMapMenu(void);
void PlaceMapCharacterIcons(void);
s32 FadeOut(s32 speed);
u16 GetFlag(enum Flag flag);
void SetFlag(enum Flag flag);
Room32 GetPlayerRoom(void);
u32 FindSaveDay(u32 day, enum Period period);
s32 RunRoomAtNight(void);

/* fades out and chooses the screen of the place chosen in the menu */
s32 EnterMapPlace(void) {
    s32 done = 0;
    u32 i;

    switch (SysState.step_2) {
        case 0:
            for (i = 0; i < MapScreen.menu_count; i++) {
                if (i != MapScreen.menu_choice) SlideOutMapMenuEntry(i);
            }
            SysState.step_2++;
            break;
        case 1: {
            s32 moving = 0;

            for (i = 0; i < MapScreen.menu_count; i++) {
                if (i != MapScreen.menu_choice && MapMenu[i].frames > 0) {
                    moving = 1;
                    break;
                }
            }
            if (!moving) SysState.step_2++;
            break;
        }
        case 2:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) SysState.step_2++;
            break;
        case 3: {
            enum Event event = SaveData.rooms[SaveData.room].event;

            if (event == EVENT_SADIE_IN_SHOP) {
                SysState.event = event;
                NEXT_MAP_STEP(MAP_STEP_SHOP);
            } else {
                if (event == 0 && SaveData.room == GetPlayerRoom()) {
                    SetFlag(FLAG_DAY_OVER);
                    SetFlag(FLAG_HOME_FOR_THE_NIGHT);
                    MapScreen.next_screen = RunRoomAtNight;
                } else {
                    SysState.event = event;
                    SysState.unused_214 = 0;
                    MapScreen.menu_frame = 0;
                    if (GetFlag(FLAG_DAY_OVER) == 1) {
                        MapScreen.next_screen = RunRoomAtNight;
                    } else {
                        u32 day = FindSaveDay(SaveData.today, SaveData.period);

                        if (SaveData.days[day].event == event) {
                            SaveData.days[day].done = 1;
                            UpdateHeadChecksum();
                        }
                        MapScreen.next_screen = NULL;
                    }
                }
                for (i = 0; i < 4; i++) SysState.unused_216[i] = 0;
                NEXT_MAP_STEP(MAP_STEP_LEAVE);
            }
            done = 1;
            break;
        }
    }
    RunMapAreaName();
    if (!done) {
        MoveMapMenu();
        PlaceMapCharacterIcons();
    }
    return done;
}
