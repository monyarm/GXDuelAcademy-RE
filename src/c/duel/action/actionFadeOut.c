#include "global.h"
#include "game/action.h"

u32 FadeOutDuelDisplay(void);

void ActionFadeOut(void) {
    if (FadeOutDuelDisplay()) ActionQueue.running = 0;
}
