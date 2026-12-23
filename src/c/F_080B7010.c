#include "global.h"
#include "structs/TextState.h"
#include "game/card.h"

extern const u16 card_total_number;

/* a Spell's or Trap's subtype, 0 for monsters */
u32 F_080B7010(u16 card) {
    if (card <= card_total_number && card) {
        switch ((s32)CARD_STATS_RACE(card_stats[card])) {
            case TYPE_SPELL:
            case TYPE_TRAP:
                return CARD_STATS_SUBTYPE(card_stats[card]);
        }
    }
    return 0;
}
