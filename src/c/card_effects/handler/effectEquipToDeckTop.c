#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

/* name: low confidence, shared by Horn of the Unicorn; Sword of Deep-Seated */
EffectHandlerStep16 EffectEquipToDeckTop(struct CardEffectArgs *args, s32 target) {
    char text[0x200];
    if (args->origin != ORIGIN_GRAVEYARD) return (EffectHandlerStep16)EffectEquip(args, target);
    ReturnCardToDeck(args->player, args->location, 1, LOCATION_CARD(args->location).card);
    return EFFECT_HANDLER_STEP_DONE;
}
