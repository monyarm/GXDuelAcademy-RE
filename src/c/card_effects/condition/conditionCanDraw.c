#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCanDraw(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
            LOCATION_U8_CARD(location).face_up) {
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_PROTECTOR_OF_THE_SANCTUARY:
                    return 0;
            }
        }
    }
    return 1;
}
