#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
void ClearDialogueFunction(s32 index);
void F_080A80C0(void);
s32 FadeOut(u32 speed);
s32 RunPda(void);
void StartScreen(ScreenFunc screen);

s32 LeaveRoomForPda(void) {
    u32 i;

    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                REG_DISPCNT = 0;
                SysState.step_2++;
            }
            break;
        case 1:
            for (i = 0; i < 3; i++) ClearDialogueFunction(i);
            F_080A80C0();
            SysState.vblank_callback = NULL;
            StartScreen(RunPda);
            break;
    }
    return 0;
}
