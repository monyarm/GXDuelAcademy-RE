#include "global.h"
#include "game/save.h"
#include "structs/CardTrade.h"

void DrawTradeSprites(void);
void LoadCardTradeScreen(s32 page);
s32 FadeIn(u32 speed);

u16 OpenCardTrade(void) {
    if (!CardTrade.substep) {
        LoadCardTradeScreen(0);
        CardTrade.substep++;
        return 0;
    }
    DrawTradeSprites();
    return FadeIn(SAVE_ANIMATION_SPEED + 1);
}
