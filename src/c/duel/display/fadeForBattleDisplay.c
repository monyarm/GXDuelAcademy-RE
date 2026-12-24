#include "global.h"
#include "structs/SaveData.h"

u16 FadeOutDuelDisplay(void);

/* the simple battle is drawn over the field, so it needs no fade; 1 once it can open */
s32 FadeForBattleDisplay(void) {
    return !SAVE_SIMPLE_BATTLE ? FadeOutDuelDisplay() : 1;
}
