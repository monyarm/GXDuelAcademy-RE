#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionRedEyesBChick(struct CardEffectArgs *args, u32 a1) {
    s32 i;
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (!ConditionCanActivate(args, a1)) return 0;
    if (!ConditionSendToGraveyard(args, a1)) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        switch (card_number_to_id[LOCATION_CARD(Duelist[args->player].hand[i]).card]) {
            case CARD_RED_EYES_B_DRAGON:
                return 1;
        }
    }
    return 0;
}
