#ifndef GAME_REMOVE_FROM_DECK_H
#define GAME_REMOVE_FROM_DECK_H

#include "game/duel.h"
#include "structs/Duelist.h"

u8 RemoveFromDeck(s32 player, s32 index);
u8 RemoveFromFusionDeck(s32 player, s32 index);

/* takes a card out of a pile (deck, fusion_deck) and moves those behind it up; returns its location */
#define DEFINE_REMOVE_FROM_PILE(Name, pile)                                    \
    u8 Name(s32 player, s32 index) {                                           \
        if (index < Duelist[player].pile##_count) {                            \
            u8 taken = Duelist[player].pile[index];                            \
                                                                               \
            for (; index < Duelist[player].pile##_count - 1; index++) {        \
                Duelist[player].pile[index] = Duelist[player].pile[index + 1]; \
                LOCATION_CARD(Duelist[player].pile[index]).zone_index = index; \
            }                                                                  \
            Duelist[player].pile##_count--;                                    \
            return taken;                                                      \
        }                                                                      \
        return LOCATION_NONE;                                                  \
    }

/* the same for a card by its location, in either of the two; the game has it twice */
#define DEFINE_REMOVE_LOCATION_FROM_DECKS(Name)                     \
    u8 Name(s32 location) {                                         \
        s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone); \
        s32 zone = LOCATION_CARD(location).zone & 0x7F;             \
        s32 index = LOCATION_CARD(location).zone_index & 0x7F;      \
                                                                    \
        switch (zone) {                                             \
            case ZONE_DECK:                                         \
                return RemoveFromDeck(player, index);               \
            case ZONE_FUSION_DECK:                                  \
                return RemoveFromFusionDeck(player, index);         \
            default:                                                \
                return LOCATION_NONE;                               \
        }                                                           \
    }

#endif
