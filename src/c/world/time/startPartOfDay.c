#include "global.h"
#include "flags.h"
#include "structs/DayState.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
u16 GetFlag(u32 flag);
s32 RunPda(void);
s32 RunRoomAtNight(void);
s32 AdvanceTime(void);

s32 StartPartOfDay(void) {
    SysState.obj_affine = NULL;
    CallsFastClearMemory(&DayState, sizeof(DayState));
    if (!SysState.unk_222_4 && SysState.unk_202_0) {
        SysState.unk_222_4 = 1;
        if (GetFlag(FLAG_FIRST_NIGHT_DONE) == 1) {
            DayState.next_screen = RunPda;
            SysState.step_1 = 4;
            return 1;
        }
        DayState.next_screen = NULL;
    } else DayState.next_screen = NULL;
    if (GetFlag(FLAG_DAY_OVER) == 1 && SysState.room_visited != 0) {
        StartScreen(RunRoomAtNight);
        return 0;
    }
    if (SysState.unk_222_3) {
        SysState.days_passed = AdvanceTime();
        SysState.unk_222_3 = 0;
    }
    return 1;
}
