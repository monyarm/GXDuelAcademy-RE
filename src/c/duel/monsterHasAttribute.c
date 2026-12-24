#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardStats.h"

struct MonsterStats
{
    u16 card;
    u8 race_attribute; /* the attribute in the upper 3 bits */
};

/* Elemental Mistress Doriado counts as WIND, WATER, FIRE and EARTH while her own attribute is unchanged */
s32 MonsterHasAttribute(struct MonsterStats *monster, s32 attribute) {
    if (monster != NULL) {
        if (card_number_to_id[monster->card] == CARD_ELEMENTAL_MISTRESS_DORIADO) {
            s32 stats = card_stats[monster->card];

            if (monster->race_attribute >> 5 == CARD_STATS_ATTRIBUTE(stats)) {
                switch (attribute) {
                    case ATTR_WATER:
                    case ATTR_FIRE:
                    case ATTR_EARTH:
                    case ATTR_WIND:
                        return 1;
                }
            }
        }
        if (monster->race_attribute >> 5 == attribute) return 1;
    }
    return 0;
}
