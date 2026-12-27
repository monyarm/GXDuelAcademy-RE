#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

extern const u32 card_stats[];
extern const u16 card_number_to_id[];
s32 FindCardEffect(u16 card);
u32 IsCardActiveInDamageStep(s32 location);

/* as the detail screen shows them */
u32 GetShownCardFlags(s32 location) {
    s32 effect = FindCardEffect(LOCATION_CARD(location).card);
    u32 flags = LOCATION_CARD(location).flags[4];

    switch (LOCATION_CARD(location).race) {
        case TYPE_TRAP:
            break;
        case TYPE_SPELL:
            if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) != SUBTYPE_QUICK_PLAY)
                flags = -1;
            break;
        default:
            if (card_effect_table[effect].flags == -1) flags = -1;
            break;
    }
    flags &= ~0x40000;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_INJECTION_FAIRY_LILY:
        case CARD_SASUKE_SAMURAI:
            flags |= 0x40000;
            break;
    }
    if (!(u16)IsCardActiveInDamageStep(location)) flags &= ~0x20000;
    return flags;
}
