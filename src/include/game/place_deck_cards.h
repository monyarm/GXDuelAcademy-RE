#ifndef GAME_PLACE_DECK_CARDS_H
#define GAME_PLACE_DECK_CARDS_H

#include "game/action.h"
#include "game/card.h"
#include "structs/DeckPool.h"
#include "structs/DuelField.h"

void AddDuelCard(u32 player, u16 card);
void FillDecks(u32 player);
void RemoveLocationFromDeck(u32 location);
void AddCardToGraveyard(u32 location);
void AddCardToRemoved(u32 location);
void AddCardToHand(u32 player, u32 location);

/* for a duel that starts with cards (struct DeckCard) already in their places, after AddDuelCard for each: put them
   there. Needs `s32 i` and `s32 used[2]`, the slots taken by the cards so far. */
#define PLACE_DECK_CARDS(cards, count)                                                                      \
    for (i = 0; i < 2; i++) {                                                                               \
        used[i] = 0;                                                                                        \
        FillDecks(i);                                                                                       \
    }                                                                                                       \
    for (i = 0; i < (count); i++) {                                                                         \
        u32 location = LOCATION((cards)[i].player, used[(cards)[i].player]);                                \
                                                                                                            \
        switch (PLACE_ZONE((cards)[i].zone)) {                                                              \
            case ZONE_FIELD:                                                                                \
                SetDuelScreenState(DUEL_SCREEN_FIELD, CardIdToNumber((cards)[i].id));                       \
            case ZONE_SPELL_TRAP:                                                                           \
                if ((cards)[i].face_up) SetCardFlagAt(location, CARD_FLAG_ACTIVATED);                       \
                else SetCardFlagAt(location, CARD_FLAG_SET_CARD_READY);                                     \
            case ZONE_MONSTER:                                                                              \
                RemoveLocationFromDeck(location);                                                           \
                LOCATION_CARD(location).zone = (cards)[i].zone;                                             \
                LOCATION_CARD(location).zone_index = (cards)[i].zone_index;                                 \
                LOCATION_CARD(location).face_up = (cards)[i].face_up;                                       \
                LOCATION_CARD(location).defense_position = (cards)[i].defense_position;                     \
                DUEL_FIELD->select                                                                          \
                    .field[LOCATION_PLAYER(LOCATION_CARD(location).zone)]                                   \
                          [PLACE_ZONE(LOCATION_CARD(location).zone) + LOCATION_CARD(location).zone_index] = \
                    location;                                                                               \
                break;                                                                                      \
            case ZONE_GRAVEYARD:                                                                            \
                RemoveLocationFromDeck(location);                                                           \
                AddCardToGraveyard(location);                                                               \
                break;                                                                                      \
            case ZONE_REMOVED:                                                                              \
                RemoveLocationFromDeck(location);                                                           \
                AddCardToRemoved(location);                                                                 \
                break;                                                                                      \
            case ZONE_HAND:                                                                                 \
                RemoveLocationFromDeck(location);                                                           \
                AddCardToHand(LOCATION_PLAYER((cards)[i].zone), location);                                  \
                break;                                                                                      \
        }                                                                                                   \
        used[(cards)[i].player]++;                                                                          \
    }

#endif
