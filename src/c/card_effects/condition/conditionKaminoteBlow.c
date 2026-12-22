#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionKaminoteBlow(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
                case CARD_CHU_SKE_THE_MOUSE_FIGHTER + 94:
                case CARD_CHU_SKE_THE_MOUSE_FIGHTER + 95:
                    if (LOCATION_U8_CARD(location).face_up) return 1;
            }
        }
    }
    return 0;
}
