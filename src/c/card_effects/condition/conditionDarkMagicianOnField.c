#include "global.h"
#include "card_ids.h"
#include "card_predicates/named_dark_magician_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDarkMagicianOnField(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i <= 9; i++) {
        u8 location = DUEL_FIELD->select.unk_0[args->player][i];
        if (location != LOCATION_NONE) {
            u32 slot = LOCATION_SLOT(location);
            if (!IS_TOKEN_SLOT(slot)) {
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                    NAMED_DARK_MAGICIAN_CASES
                    if (LOCATION_U8_CARD(location).face_up) return 1;
                }
            }
        }
    }
    return 0;
}
