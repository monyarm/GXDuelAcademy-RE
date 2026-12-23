#include "global.h"
#include "rooms.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
void F_080BD6C8(s32 index);
void F_0809C030(void);
void F_080A1814(void);
void F_080A80C0(void);
void F_080BDA90(void);
u16 F_080E67A4(void);
void ClearFlag(s32 flag);
s32 RunDay(void);
void StartScreen(ScreenFunc screen);

/* ends the day: clears what lasts one day, counts the days to the next weekend on Mondays, starts the next */
s32 EndDay(void) {
    u32 i;

    REG_DISPCNT = 0;
    for (i = 0; i < 3; i++) F_080BD6C8(i);
    F_0809C030();
    F_080A1814();
    F_080A80C0();
    SysState.vblank_callback = NULL;
    if (SaveData.week_day % 7 == 1) {
        F_080BDA90();
        SysState.unk_21E = F_080E67A4();
    }
    ClearFlag(2);
    ClearFlag(79);
    ClearFlag(21);
    for (i = 0; i < 26; i++) SaveData.unk_4E9C[i].unk_0_1 = 0;
    SysState.unk_222_1 = 0;
    SaveData.room = 0;
    StartScreen(RunDay);
    return 0;
}
