#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CallCanTarget(struct CardEffectArgs *args, u32 target);
void QueueShowCardCutIn(u32 player, u32 location);

/* a face-down card is shown first, and turned back down if it is not one the effect destroys */
s32 EffectDestroySpellTrapTarget(struct CardEffectArgs *args) {
    if (args->negated) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ORD_4090:
        case CARD_TRAP_MASTER:
        case CARD_ARMED_NINJA:
        case CARD_DE_SPELL:
        case CARD_CRIMSON_NINJA:
            break;
        default:
            return 0;
    }
    if (args->target_count == 1) {
        u16 location = args->targets[0];

        switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                if (LOCATION_CARD(location).face_up) {
                    if (CallCanTarget(args, location)) DestroyCard(args->player, location, args->location);
                    return 0;
                }
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), location);
                QueueShowCardCutIn(args->player, location);
                LOCATION_CARD(location).face_up = 1;
                if (CallCanTarget(args, location)) {
                    LOCATION_CARD(location).face_up = 0;
                    DestroyCard(args->player, location, args->location);
                } else {
                    LOCATION_CARD(location).face_up = 0;
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), location);
                }
        }
    }
    return 0;
}
