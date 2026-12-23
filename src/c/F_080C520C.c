#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/MapMenu.h"
#include "game/save.h"
#include "game/steps.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);
s32 F_080C4E78(void);
extern const StepFunc pda_steps[];

s32 F_080C520C(void) {
    if (F_080C4E78() && FadeOut(SAVE_ANIMATION_SPEED + 1)) return 1;
    return 0;
}

s32 RunPda(void) {
    if (pda_steps[SysState.step_0] != NULL) {
        if (pda_steps[SysState.step_0]()) {
            SysState.step_1 = 0;
            RESET_STEPS_FROM_2();
            SysState.step_0++;
        }
        return 0;
    }
    return 1;
}
