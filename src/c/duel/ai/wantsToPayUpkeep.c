#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/UpkeepCost.h"

extern const struct UpkeepCost upkeep_costs[];
s32 FindUpkeepCost(s32 location);

#define IS_WORTH_IT(points) ((u32)Duelist[1].life_points > (points) || (u32)Duelist[0].life_points < 1000)

/* whether the AI pays the Life Points a card costs in each Standby Phase: with more than some of its own, or when
   the player has few left */
s32 WantsToPayUpkeep(s32 location) {
    s32 entry = FindUpkeepCost(location);

    if (upkeep_costs[entry].kind == 0) {
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_MESSENGER_OF_PEACE:
                return 1;
            case CARD_IMPERIAL_ORDER:
                if (IS_WORTH_IT(2000)) return 1;
                return 0;
            case CARD_MASK_OF_BRUTALITY:
                if (IS_WORTH_IT(3000)) return 1;
                return 0;
            case CARD_FAIRY_BOX:
                if (IS_WORTH_IT(2000)) return 1;
                return 0;
        }
    }
    return 0;
}
