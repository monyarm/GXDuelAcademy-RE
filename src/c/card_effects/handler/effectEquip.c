#include "global.h"

#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 EffectEquip(struct CardEffectArgs *args, s32 a1, s32 a2, s32 a3) {

    s32 action;
    s32 v4;

    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (CARD_EFFECT_ARGS_TARGET_COUNT(args) == 0) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(args->target).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->target).face_up) {

        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case 4806:
            case CARD_SCROLL_OF_BEWITCHMENT:
                if (args->player) {
                    action = ACTION_PLAYER_1 | 61;
                } else {
                    action = 61;
                }
                QueueActionParams(action, args->location, args->unk_A[0]);
                break;
            case CARD_ORD_4877:
            case CARD_ORD_4890:
                if (args->player) {
                    v4 = ACTION_PLAYER_1 | 66;
                } else {
                    v4 = 66;
                }
                QueueActionParam(v4, args->location);
                break;
        }
        F_0801A600(args->player, args->location, args->target);
    }
    return 0;
}
