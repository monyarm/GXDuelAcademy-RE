#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "structs/DuelField.h"

RitualCheck16 CheckRitualSummon(u32 player, u32 monster, u8 *list, s32 count, u32 check_excess,
                                u32 must_be_exact);
s32 GetMonsterLevelAt(s32 location);

/* the highest Level first */
#define SORT_BY_LEVEL()                                                          \
    last = count - 1;                                                            \
    do {                                                                         \
        sorted = 1;                                                              \
        for (i = 0; i < last && sorted; i++) {                                   \
            if (GetMonsterLevelAt(found[i]) < GetMonsterLevelAt(found[i + 1])) { \
                u8 other = found[i];                                             \
                                                                                 \
                found[i] = found[i + 1];                                         \
                found[i + 1] = other;                                            \
                sorted = 0;                                                      \
            }                                                                    \
        }                                                                        \
    } while (!sorted)

/* Finds Tributes on the field and in the hand to summon `monster` with the Ritual Spell at `ritual`: tries the one with
   the highest Level, then the first two, ..., and again without the highest when that is too much.
   Returns a RitualCheck, with the number of Tributes in the high byte. */
s32 FindRitualTributes(s32 player, u8 monster, u8 ritual, u8 *tributes) {
    u8 found[128];
    s32 count = 0;
    s32 must_be_exact = 0;
    s32 i, last, sorted, tried;

    for (i = 0; i < 5; i++) {
        u32 at = DUEL_FIELD->select.field[player][i];

        if (at != LOCATION_NONE && at != monster && at != ritual && GetMonsterLevelAt(at) > 0)
            found[count++] = at;
    }
    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 at = Duelist[player].hand[i];

        if (at != LOCATION_NONE && at != monster && at != ritual && GetMonsterLevelAt(at) > 0)
            found[count++] = at;
    }
    SORT_BY_LEVEL();
    switch (card_number_to_id[LOCATION_CARD(ritual).card]) {
        case CARD_CONTRACT_WITH_THE_ABYSS:
        case CARD_EARTH_CHANT:
            must_be_exact = 1;
            break;
    }
    tried = 1;
    for (;;) {
        switch (CheckRitualSummon(player, monster, found, tried, 0, must_be_exact)) {
            case RITUAL_POSSIBLE:
            case RITUAL_TOO_MANY_TRIBUTES:
                for (i = 0; i < tried; i++) tributes[i] = found[i];
                return HALFWORD(RITUAL_POSSIBLE, tried);
            case RITUAL_LEVELS_TOO_LOW:
                if (tried < count) {
                    tried++;
                    break;
                }
                return RITUAL_LEVELS_TOO_LOW;
            case RITUAL_LEVELS_TOO_HIGH:
                if (count > 1) {
                    s32 left;

                    SORT_BY_LEVEL();
                    for (i = 0, left = last; i < left; i++) found[i] = found[i + 1];
                    count = last;
                    tried = 1;
                    break;
                }
                return RITUAL_LEVELS_TOO_HIGH;
            case RITUAL_NO_FREE_ZONE: {
                /* one of the Tributes must leave the field */
                s32 swapped = 0;

                for (i = 0; i < tried && !swapped; i++) {
                    if (PLACE_ZONE(LOCATION_CARD(found[i]).zone) != ZONE_MONSTER) {
                        s32 j;

                        for (j = i + 1; j < count && !swapped; j++) {
                            if (PLACE_ZONE(LOCATION_CARD(found[j]).zone) == ZONE_MONSTER) {
                                u8 other = found[j];

                                found[j] = found[i];
                                found[i] = other;
                                swapped = 1;
                            }
                        }
                    }
                }
                if (swapped) {
                    tried = 1;
                    break;
                }
                return RITUAL_NO_FREE_ZONE;
            }
            default:
                return RITUAL_NO_RITUAL_MONSTER;
        }
    }
}
