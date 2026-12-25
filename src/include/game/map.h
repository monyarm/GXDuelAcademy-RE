#ifndef GAME_MAP_H
#define GAME_MAP_H

#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

/* the places of the steps in map_screen_steps */
enum MapStep
{
    MAP_STEP_CHOOSE_AREA = 3,
    MAP_STEP_AREA_MENU,
    MAP_STEP_ENTER_PLACE,
    MAP_STEP_CLOSE_MENU,
    MAP_STEP_PDA,
    MAP_STEP_SHOP,
    MAP_STEP_ENDING,
    MAP_STEP_NEW_MAIL,
    MAP_STEP_LEAVE,
};

/* goes on with a step once the current one returns 1, which moves on to the next */
#define NEXT_MAP_STEP(step) (SysState.step_1 = (step) - 1)

/* leaves the island map for another screen, which stands for a room; 1 once it is faded out */
#define DEFINE_LEAVE_MAP(name, next, next_room)               \
    s32 FadeOut(s32 speed);                                   \
    s32 next(void);                                           \
                                                              \
    s32 name(void) {                                          \
        s32 done = 0;                                         \
                                                              \
        switch (SysState.step_2) {                            \
            case 0:                                           \
                if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) { \
                    SysState.map_area = MapCursor.area;       \
                    SysState.step_2++;                        \
                }                                             \
                break;                                        \
            case 1:                                           \
                MapScreen.menu_frame = 0;                     \
                MapScreen.next_screen = next;                 \
                NEXT_MAP_STEP(MAP_STEP_LEAVE);                \
                SaveData.room = next_room;                    \
                done = 1;                                     \
                break;                                        \
        }                                                     \
        return done;                                          \
    }

#endif
