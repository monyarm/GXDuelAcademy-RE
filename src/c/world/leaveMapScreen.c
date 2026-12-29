#include "global.h"
#include "counters.h"
#include "flags.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunRoom(void);
void AddToCounter(enum Counter, u32);
void SetFlag(enum Flag);
void StartScreen(ScreenFunc);

s32 LeaveMapScreen(void) {
    CloseSprites();
    SysState.vblank_callback = NULL;
    REG_DISPCNT = 0;
    if (MapScreen.next_screen != NULL) StartScreen(MapScreen.next_screen);
    else {
        StartScreen(RunRoom);
        SysState.map_area = 0xFFFF;
        if (SaveData.player.dorm == DORM_SLIFER) {
            if (SaveData.room == ROOM_SLIFER_RED_DORM_YOUR_ROOM) {
                SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].running = 1;
                AddToCounter(COUNTER_DAYS_IN_MY_ROOM, 1);
            } else {
                SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].count = 0;
                SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].running = 0;
                SetFlag(FLAG_LEFT_MY_ROOM);
            }
        }
    }
    return 0;
}
