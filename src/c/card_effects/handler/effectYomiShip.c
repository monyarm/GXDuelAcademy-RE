#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectYomiShip(struct CardEffectArgs *args) {
    if (!args->negated) {
        CleanupCardActions();
        if (LOCATION_SLOT(LOCATION_CARD(args->unk_4).zone) == ZONE_MONSTER)
            SendCardToGraveyard(args->unk_4,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        if (LOCATION_SLOT(LOCATION_CARD(args->unk_6).zone) == ZONE_MONSTER)
            SendCardToGraveyard(args->unk_6,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        ProcessCardActions();
    }
    return 0;
}
