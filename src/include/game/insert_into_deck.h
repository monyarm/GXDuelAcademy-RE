#ifndef GAME_INSERT_INTO_DECK_H
#define GAME_INSERT_INTO_DECK_H

#include "structs/DuelCard.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

void ResetCardStats(u8 location);
void ClearCardFlagAt(u8 location, enum CardFlag flag);

s32 InsertIntoDeck(s32 player, s32 index, u8 location);
s32 InsertIntoFusionDeck(s32 player, s32 index, u8 location);

/* puts a card into a pile (deck, fusion_deck) at an index and moves those from there on back */
#define DEFINE_INSERT_INTO_PILE(Name, pile, ZONE)                                              \
    s32 Name(s32 player, s32 index, u8 location) {                                             \
        s32 i;                                                                                 \
                                                                                               \
        if (index < 0) index = 0;                                                              \
        if (index > Duelist[player].pile##_count) index = Duelist[player].pile##_count;        \
        ResetCardStats(location);                                                              \
        ClearCardFlagAt(location, CARD_FLAG_PROPERLY_SUMMONED);                                \
        for (i = Duelist[player].pile##_count; i > index; i--) {                               \
            u16 moved;                                                                         \
                                                                                               \
            Duelist[player].pile[i] = Duelist[player].pile[i - 1];                             \
            moved = Duelist[player].pile[i];                                                   \
            LOCATION_CARD(moved).zone_index = i;                                               \
        }                                                                                      \
        Duelist[player].pile##_count++;                                                        \
        Duelist[player].pile[index] = location;                                                \
        LOCATION_CARD(location).zone = PLAYER_ZONE(player & 1, ZONE);                          \
        LOCATION_CARD(location).zone_index = index;                                            \
        switch (card_number_to_id[LOCATION_CARD(location).card]) {                             \
            case CARD_COPYCAT:                                                                 \
            case CARD_UFOROID_FIGHTER:                                                         \
                LOCATION_CARD(location).effect_value = 0xFFFF; /* no ATK and DEF chosen yet */ \
                break;                                                                         \
            case CARD_MEGAROCK_DRAGON:                                                         \
                LOCATION_CARD(location).effect_value = 0;                                      \
                break;                                                                         \
            case CARD_HOMUNCULUS_THE_ALCHEMIC_BEING:                                           \
                LOCATION_CARD(location).effect_value =                                         \
                    CARD_STATS_ATTRIBUTE(card_stats[LOCATION_CARD(location).card]);            \
                break;                                                                         \
        }                                                                                      \
        return 1;                                                                              \
    }

#endif
