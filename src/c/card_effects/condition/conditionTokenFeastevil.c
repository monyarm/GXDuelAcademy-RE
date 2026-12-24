#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionTokenFeastevil(struct CardEffectArgs *args) {
    s32 player, i;
    u16 slot;
    if (args->event != CARD_EFFECT_EVENT_SPECIAL_SUMMONED) return 0;
    slot = LOCATION_SLOT(args->event_value);
    if (!IS_TOKEN_SLOT(slot)) return 0;
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 10; i++) {
            u32 location = DUEL_FIELD->select.field[player][i];
            if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return 1;
        }
    }
    return 0;
}
