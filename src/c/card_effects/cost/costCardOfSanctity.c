#include "global.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CostCardOfSanctity(struct CardEffectArgs *args) {
    s32 i;
    CleanupCardActions();
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        SendCardToGraveyard(Duelist[args->player].hand[i], CARD_DESTINATION_REMOVED, args->location);
    }
    for (i = 0; i <= ZONE_FIELD; i++) {
        u32 location = TargetSelect.field[args->player][i];
        if (location != LOCATION_NONE && location != args->location &&
            !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            SendCardToGraveyard(location, CARD_DESTINATION_REMOVED, args->location);
        }
    }
    ProcessCardActions();
    return 1;
}
