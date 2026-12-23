#ifndef GAME_MAP_H
#define GAME_MAP_H

#include "structs/MapCursor.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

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
                    SysState.unk_220 = MapCursor.unk_28;      \
                    SysState.step_2++;                        \
                }                                             \
                break;                                        \
            case 1:                                           \
                MapScreen.unk_C = 0;                          \
                MapScreen.unk_1538 = next;                    \
                SysState.step_1 = 10;                         \
                SaveData.room = next_room;                    \
                done = 1;                                     \
                break;                                        \
        }                                                     \
        return done;                                          \
    }

#endif
