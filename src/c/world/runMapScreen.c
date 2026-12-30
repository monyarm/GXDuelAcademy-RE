#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/steps.h"

#define HAS_FRAME_WORK(step) ((step) != 0 && (step) != 11 && (step) != 9)

extern const StepFunc map_screen_steps[];

void MapScreenStub(void);
void DrawMapScreenSprites(void);

s32 RunMapScreen(void) {
    s32 step;

    if (map_screen_steps[step = SysState.step_1] != NULL) {
        s32 current;

        if (HAS_FRAME_WORK(step)) MapScreenStub();
        if (map_screen_steps[SysState.step_1]()) {
            SysState.step_1++;
            RESET_STEPS_FROM_2();
        }
        current = SysState.step_1;
        if (HAS_FRAME_WORK(current)) DrawMapScreenSprites();
        return 0;
    }
    return 1;
}
