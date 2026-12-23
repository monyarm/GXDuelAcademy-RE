#include "global.h"
#include "structs/EndingScreen.h"
#include "game/save.h"
#include "game/steps.h"
#include "structs/MapCursor.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);
void BgResetOffsets(void);
void F_080DB820(void);
s32 RunEnding(void);

/* the map screen's step that plays the ending, then starts the map screen again */
u16 LeaveMapForEnding(void) {
    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 1) break;
            SysState.unk_220 = MapCursor.unk_28;
            BgResetOffsets();
            SysState.step_2++;
            break;
        case 1:
            F_080DB820();
            SysState.step_2++;
            break;
        case 2:
            if (RunEnding() != 1) break;
            SysState.step_2++;
            break;
        case 3:
            SysState.step_1 = 0;
            RESET_STEPS_FROM_2();
            break;
    }
    return 0;
}
