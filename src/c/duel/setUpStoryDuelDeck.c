#include "global.h"
#include "structs/Duelist.h"
#include "structs/DeckPool.h"
#include "game/duel.h"
#include "game/insert_into_deck.h"
#include "structs/DuelField.h"

void RemoveLocationFromDeck(s32 location);
void RemoveLocationFromFusionDeck(s32 location);
void AddCardToGraveyard(u8 location);
void AddCardToRemoved(u8 location);
void QueueActionParams3(u16 id, u16 a, u16 b, u16 c);

/* moves the cards a story duel starts with to their places, and queues its first actions */
void SetUpStoryDuelDeck(s32 duel) {
    const struct Deck *deck = deck_char_table[duel].deck;
    const struct DeckCard *cards = deck->cards;
    const struct DeckAction *actions = deck->start_actions;
    s32 count = deck->card_count;
    s32 action_count = deck->start_action_count;
    s32 used[2];
    s32 i;

    for (i = 0; i < 2; i++) used[i] = 0;
    for (i = 0; i < count; i++) {
        s32 location = LOCATION(cards[i].player, used[cards[i].player]);

        switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
            case ZONE_DECK:
                RemoveLocationFromDeck(location);
                break;
            case ZONE_FUSION_DECK:
                RemoveLocationFromFusionDeck(location);
                break;
        }
        switch (PLACE_ZONE(cards[i].zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                LOCATION_CARD(location).zone = cards[i].zone;
                LOCATION_CARD(location).zone_index = cards[i].zone_index;
                LOCATION_CARD(location).face_up = cards[i].face_up;
                LOCATION_CARD(location).defense_position = cards[i].defense_position;
                DUEL_FIELD->select
                    .field[LOCATION_PLAYER(LOCATION_CARD(location).zone)]
                          [PLACE_ZONE(LOCATION_CARD(location).zone) + LOCATION_CARD(location).zone_index] =
                    location;
                break;
            case ZONE_GRAVEYARD:
                AddCardToGraveyard(location);
                break;
            case ZONE_REMOVED:
                AddCardToRemoved(location);
                break;
            case ZONE_HAND:
                LOCATION_CARD(location).zone = cards[i].zone;
                LOCATION_CARD(location).zone_index = cards[i].zone_index;
                if (Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].hand_count <
                    LOCATION_CARD(location).zone_index + 1)
                    Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].hand_count =
                        LOCATION_CARD(location).zone_index + 1;
                Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)]
                    .hand[ZONE_INDEX(LOCATION_CARD(location))] = location;
                break;
            case ZONE_DECK:
                InsertIntoDeck(LOCATION_PLAYER(cards[i].zone), cards[i].zone_index, location);
                break;
            case ZONE_FUSION_DECK:
                InsertIntoFusionDeck(LOCATION_PLAYER(cards[i].zone), cards[i].zone_index, location);
                break;
        }
        used[cards[i].player]++;
    }
    for (i = 0; i < action_count; i++)
        QueueActionParams3(actions[i].action, actions[i].params[0], actions[i].params[1],
                           actions[i].params[2]);
}
