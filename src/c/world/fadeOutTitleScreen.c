#include "global.h"
#include "game/title_screen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOutTitleScreen(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
        END_TITLE_STEP_WITH(TITLE_STEP_INIT);
        return 1;
    }
    return 0;
}
