#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectDestroyAtEndPhase(struct CardEffectArgs *args) {
    switch (LOCATION_SLOT(LOCATION_CARD(args->unk_6).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            QueueActionParam(ACTION_REFRESH_SELECTED_CARD, args->unk_6);
            if (!LOCATION_CARD(args->unk_6).lifetime) QueueActionParams(ACTION_SET_LIFETIME, args->unk_6, 5);
    }
    return 0;
}
