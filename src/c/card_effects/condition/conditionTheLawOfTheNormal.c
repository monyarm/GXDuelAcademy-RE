#include "global.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* five face-up Normal Monsters or Tokens up to Level 2 on the player's side */
s32 ConditionTheLawOfTheNormal(struct CardEffectArgs *args) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];

        if (location == LOCATION_NONE) return 0;
        if (!LOCATION_CARD(location).face_up) return 0;
        if (!IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
            u32 card = LOCATION_CARD(location).card;

            if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
            if (CARD_STATS_CATEGORY(card_stats[card]) != CATEGORY_NORMAL) return 0;
        }
        /* the mask only makes the comparison unsigned, as the original's is */
        switch (LOCATION_CARD(location).level & 15u) {
            case 0:
            case 1:
            case 2:
                break;
            default:
                return 0;
        }
    }
    return 1;
}
