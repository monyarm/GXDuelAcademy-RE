#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionBubbleShuffle(struct CardEffectArgs *args) {
    s32 i;
    s32 found;
    for (i = 0, found = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location == LOCATION_NONE || IS_TOKEN_SLOT(LOCATION_SLOT(location))) continue;
        if (!LOCATION_U8_CARD(location).face_up || LOCATION_U8_CARD(location).defense_position) continue;
        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_ELEMENTAL_HERO_BUBBLEMAN:
                found = 1;
        }
    }
    if (!found) return 0;
    for (i = 0, found = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
        if (location == LOCATION_NONE || IS_TOKEN_SLOT(LOCATION_SLOT(location))) continue;
        if (!LOCATION_U8_CARD(location).face_up || LOCATION_U8_CARD(location).defense_position) continue;
        found = 1;
    }
    if (!found) return 0;
    return 1;
}
