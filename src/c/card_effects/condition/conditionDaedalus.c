#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionDaedalus(struct CardEffectArgs *args, u32 target) {
    u32 location = DUEL_FIELD->select.field[args->player][ZONE_FIELD];
    if (!ConditionSendToGraveyard(args, target)) return 0;
    if (location == LOCATION_NONE) return 0;
    switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
        case CARD_UMI:
        case CARD_A_LEGENDARY_OCEAN:
            if (LOCATION_U8_CARD(location).face_up) return 1;
    }
    return 0;
}
