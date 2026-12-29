#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
// used only by cut card 6102 (Dark Mimic LV3); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut6102(struct CardEffectArgs *args)
{
    s32 count;
    count = 1;
    if (TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) count = 2;
    DrawCards(args->player, count);
    return EFFECT_HANDLER_STEP_DONE;
}
