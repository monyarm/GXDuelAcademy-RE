#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionJarRobber(struct CardEffectArgs *args, struct CardEffectArgs *other) {
    if (other != 0 && card_number_to_id[LOCATION_CARD(other->location).card] == CARD_POT_OF_GREED)
        return (u16)ConditionCanDraw(args, other);
    return 0;
}
