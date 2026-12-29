#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/Duelist.h"

s32 FindRitualMonsterInHand(s32 player, s32 ritual);
RitualCheck8 FindRitualTributes(s32 player, u8 monster, u8 ritual, u8 *tributes);

static inline u32 RitualMonster(u32 entry) {
    return ritual_table[entry].monster;
}

/* the monsters in the hand that the Ritual Spell at `ritual` can summon now; returns their number */
s32 ListRitualCandidates(s32 player, s32 ritual, u8 *candidates) {
    u8 tributes[128];
    s32 count = 0;
    u32 i;

    for (i = 0; i < RITUAL_COUNT + 1; i++) {
        s32 usable = 0;

        switch (card_number_to_id[LOCATION_CARD(ritual).card]) {
            case CARD_CONTRACT_WITH_THE_ABYSS:
                if (CARD_STATS_ATTRIBUTE(card_stats[CardIdToNumber(RitualMonster(i))]) == ATTR_DARK)
                    usable = 1;
                break;
            case CARD_EARTH_CHANT:
                if (CARD_STATS_ATTRIBUTE(card_stats[CardIdToNumber(RitualMonster(i))]) == ATTR_EARTH)
                    usable = 1;
                /* LIGHT, but its text makes it EARTH too */
                if (RitualMonster(i) == CARD_ELEMENTAL_MISTRESS_DORIADO) usable = 1;
                break;
            default:
                if (ritual_table[i].ritual_spell == card_number_to_id[LOCATION_CARD(ritual).card]) usable = 1;
                break;
        }
        if (usable) {
            u8 monster = FindRitualMonsterInHand(player, i);

            if (monster != LOCATION_NONE) {
                RitualCheck8 check = FindRitualTributes(player, monster, ritual, tributes);

                if (check == RITUAL_POSSIBLE || check == RITUAL_TOO_MANY_TRIBUTES)
                    candidates[count++] = monster;
            }
        }
    }
    return count;
}
