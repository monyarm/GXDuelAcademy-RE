#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void FastClearMemory(void *dst, s32 size);

/* parameters: the Life Points of player 0 as a word and those of player 1 */
void ActionSetLifePoints(void) {
    struct Duelist *duelists = Duelist;
    FastClearMemory(&EffectContext, sizeof(struct EffectContext));
    duelists[0].life_points = ACTION_PARAM_WORD(0);
    duelists[1].life_points = ActionQueue.current.params[2];
    ((struct DuelField *)duelists)->select.phase = 6;
    ActionQueue.running = 0;
}
