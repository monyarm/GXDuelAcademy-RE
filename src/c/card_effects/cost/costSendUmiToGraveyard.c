#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CostSendUmiToGraveyard(struct CardEffectArgs *args) {
    s32 location = DUEL_FIELD->select.field[args->player][ZONE_FIELD];
    if (location != LOCATION_NONE) {
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_UMI:
            case CARD_A_LEGENDARY_OCEAN:
                if (LOCATION_CARD(location).face_up)
                    MoveCardToGraveyard(args->player, location, args->location);
        }
    }
    return 1;
}
