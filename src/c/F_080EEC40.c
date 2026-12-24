#include "global.h"
#include "flags.h"
#include "structs/MapScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 RunRoom(void);
void F_080A80C0(void);
void F_080E6CAC(u32, u32);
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
        if (SaveData.dorm == DORM_SLIFER) {
            if (SaveData.room == 20) {
                SaveData.card_counts[22].unk_0_0 = 1;
                F_080E6CAC(22, 1);
            } else {
                SaveData.card_counts[22].count = 0;
                SaveData.card_counts[22].unk_0_0 = 0;
                SetFlag(FLAG_LEFT_MY_ROOM);
            }
        }
    }
    return 0;
}
