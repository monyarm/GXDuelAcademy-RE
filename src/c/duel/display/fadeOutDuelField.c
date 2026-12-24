#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);

s32 FadeOutDuelField(void) {
    if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
        DuelFieldState.unk_0_0 = 0;
        SysState.vblank_callback = NULL;
        return 1;
    } else {
        return 0;
    }
}
