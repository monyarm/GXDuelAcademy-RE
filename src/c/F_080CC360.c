#include "global.h"
#include "game/screen.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
u16 GetFlag(u32 flag);
s32 RunPda(void);
s32 RunRoomAtNight(void);
s32 F_080E67A4(void);

s32 F_080CC360(void) {
    SysState.obj_affine = NULL;
    CallsFastClearMemory(&NextScreen, 112);
    if (!SysState.unk_222_4 && SysState.unk_202_0) {
        SysState.unk_222_4 = 1;
        if (GetFlag(4) == 1) {
            NextScreen = RunPda;
            SysState.step_1 = 4;
            return 1;
        }
        NextScreen = NULL;
    } else NextScreen = NULL;
    if (GetFlag(2) == 1 && SysState.unk_222_1 != 0) {
        StartScreen(RunRoomAtNight);
        return 0;
    }
    if (SysState.unk_222_3) {
        SysState.unk_21E = F_080E67A4();
        SysState.unk_222_3 = 0;
    }
    return 1;
}
