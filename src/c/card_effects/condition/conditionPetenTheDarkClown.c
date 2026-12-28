#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionPetenTheDarkClown(struct CardEffectArgs *args, u32 target) {
    if (!CanBanishFromGraveyard(args->player)) return 0;
    if (!ConditionCanActivate(args, target)) return 0;
    if (!CountEmptyFieldSlots(args->player)) return 0;
    if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                               args->location))
        return 0;
    return 1;
}
