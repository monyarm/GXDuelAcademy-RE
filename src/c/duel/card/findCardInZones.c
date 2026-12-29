#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 CardMatchesFilter(u32 location, enum CardId card, enum ZoneMask zones, u32 states);

#define TRY_CARD(slot)                                      \
    u32 location = DUEL_FIELD->select.field[player][slot];  \
                                                            \
    if (location != LOCATION_NONE && location != except &&  \
        CardMatchesFilter(location, card, zones, states)) { \
        count++;                                            \
        if (found) *found = location;                       \
        if (first_only) return 1;                           \
    }

/* how many match, or with first_only whether one does; `found` gets the location of the last one */
s32 FindCardInZones(CardId16 card, u32 except, u16 players, ZoneMask16 zones, CardStateMask16 states,
                    u16 first_only, u8 *found) {
    s32 count = 0;
    s32 player, zone, i;

    if (found) *found = LOCATION_NONE;
    for (player = 0; player < 2; player++) {
        if (!HAS_BIT(players, player)) continue;
        zone = ZONE_MASK_MONSTER;
        while (1) {
            if (zone & zones) {
                switch (zone) {
                    case ZONE_MASK_MONSTER:
                        for (i = ZONE_MONSTER; i < ZONE_SPELL_TRAP; i++) {
                            TRY_CARD(i)
                        }
                        break;
                    case ZONE_MASK_SPELL_TRAP:
                        for (i = ZONE_SPELL_TRAP; i < ZONE_FIELD; i++) {
                            TRY_CARD(i)
                        }
                        break;
                    case ZONE_MASK_FIELD: {
                        TRY_CARD(ZONE_FIELD)
                        break;
                    }
                }
            }
            switch (zone) {
                case ZONE_MASK_MONSTER:
                    zone = ZONE_MASK_SPELL_TRAP;
                    continue;
                case ZONE_MASK_SPELL_TRAP:
                    zone = ZONE_MASK_FIELD;
                    continue;
            }
            break;
        }
    }
    return count;
}
