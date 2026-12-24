#include "global.h"
#include "counters.h"
#include "flags.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunRoom(void);
void F_080A80C0(void);
void AddToCounter(u32, u32);
void SetFlag(u32);
void StartScreen(ScreenFunc);

/* leaves the island map */
s32 F_080EEC40(void) {
    F_080A80C0();
    SysState.vblank_callback = NULL;
    REG_DISPCNT = 0;
    if (MapScreen.unk_1538 != NULL) StartScreen(MapScreen.unk_1538);
    else {
        StartScreen(RunRoom);
        SysState.unk_220 = 0xFFFF;
        if (SaveData.player.dorm == DORM_SLIFER) {
            if (SaveData.room == 20) {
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
