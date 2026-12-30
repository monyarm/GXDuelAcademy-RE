#include "global.h"
#include "game/title_screen.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/steps.h"

#define HAS_FRAME_WORK(step) ((step) != TITLE_STEP_INIT && (step) != TITLE_STEP_START_GAME)

extern const StepFunc title_steps[];

void AdvanceTitleScreenFrames(void);
void TitleScreenStub(void);

s32 RunTitleScreen(void) {
    s32 step;

    if (title_steps[step = SysState.step_1] != NULL) {
        s32 current;

        if (HAS_FRAME_WORK(step)) AdvanceTitleScreenFrames();
        if (title_steps[SysState.step_1]()) {
            SysState.step_1++;
            RESET_STEPS_FROM_2();
        }
        current = SysState.step_1;
        if (HAS_FRAME_WORK(current)) TitleScreenStub();
        return 0;
    }
    return 1;
}
