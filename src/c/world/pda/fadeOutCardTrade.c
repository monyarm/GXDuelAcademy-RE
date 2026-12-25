#include "global.h"
#include "game/save.h"

void DrawTradeSprites(void);
s32 FadeOut(u32 speed);

u16 FadeOutCardTrade(void) {
    DrawTradeSprites();
    return FadeOut(SAVE_ANIMATION_SPEED + 1);
}
