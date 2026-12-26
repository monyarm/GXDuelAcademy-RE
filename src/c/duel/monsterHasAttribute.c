#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardStats.h"
#include "structs/CurrentStats.h"
#include "game/duel.h"

/* Elemental Mistress Doriado counts as WIND, WATER, FIRE and EARTH while her own attribute is unchanged */
s32 MonsterHasAttribute(struct CurrentStats *monster, s32 attribute) {
    if (monster != NULL) {
        if (card_number_to_id[monster->card] == CARD_ELEMENTAL_MISTRESS_DORIADO) {
            if (monster->attribute == CARD_STATS_ATTRIBUTE(card_stats[monster->card])) {
                switch (attribute) {
                    case ATTR_WATER:
                    case ATTR_FIRE:
                    case ATTR_EARTH:
                    case ATTR_WIND:
                        return 1;
                }
            }
        }
        if (monster->attribute == attribute) return 1;
    }
    return 0;
}
