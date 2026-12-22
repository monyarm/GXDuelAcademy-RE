#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDesCroaking(struct CardEffectArgs *args) {
    s32 i = 0;
    s32 count = 0;
    for (; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_DES_FROG:
                    if (LOCATION_U8_CARD(location).face_up) {
                        count++;
                        if (count > 2) return 1;
                    }
            }
        }
    }
    return 0;
}
