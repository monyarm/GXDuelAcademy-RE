#include "global.h"
#include "game/action.h"

u32 FadeInDuelDisplay(void);

void ActionFadeIn(void) {
    if (!ActionQueue.current.params[0] || FadeInDuelDisplay()) ActionQueue.running = 0;
}
