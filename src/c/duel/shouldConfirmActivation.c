#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardStats.h"

extern s32 card_stats[];

s32 ShouldConfirmActivation(u16 card) {
    if (SAVE_CONFIRM_ACTIVATION != 0) {
        if (CARD_STATS_RACE(card_stats[card]) != TYPE_TRAP) {
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_QUICK_PLAY)
                return 1;
        } else {
            if (CARD_STATS_SUBTYPE(card_stats[card]) != SUBTYPE_COUNTER) return 1;
        }
    }
    return 0;
}
