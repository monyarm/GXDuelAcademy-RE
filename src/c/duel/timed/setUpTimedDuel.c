#include "global.h"
#include "structs/DeckPool.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/LinkMatch.h"
#include "structs/DuelProgress.h"

s32 GetTimedDuelSeconds(u32 duel);
void SetDuelTimers(s32 seconds);
u16 CardIdToNumber(u16 id);
extern const char str_this_is_unsupported_card[];
void DebugPrintf(const char *format, ...);
void AddDuelCard(u32 player, u16 card);
void FillDecks(u32 player);
void SetDuelScreenState(s32 state, u32 value);
void SetCardFlagAt(u32 location, u32 flag);
void RemoveLocationFromDeck(u32 location);
void AddCardToGraveyard(u32 location);
void AddCardToRemoved(u32 location);
void AddCardToHand(u32 player, u32 location);

void SetUpTimedDuel(u32 duel) {
    const struct Deck *deck = deck_pool_table[duel].deck;
    const struct DeckCard *cards = deck->cards;
    s32 count = deck->card_count;
    s32 used[2];
    s32 i;

    for (i = 0; i < 2; i++) DuelProgress.shown_life_points[i] = deck->life_points[i];
    LinkMatch.time_limit = 1;
    SetDuelTimers(GetTimedDuelSeconds(duel));
    for (i = 0; i < deck->card_count; i++) {
        if (!CardIdToNumber(cards[i].id)) {
            DebugPrintf(str_this_is_unsupported_card, cards[i].id);
        } else {
            u32 player = cards[i].player;

            AddDuelCard(player, CardIdToNumber(cards[i].id));
        }
    }
    for (i = 0; i < 2; i++) {
        used[i] = 0;
        FillDecks(i);
    }
    for (i = 0; i < count; i++) {
        u32 location = cards[i].player << 7 | LOCATION_SLOT(used[cards[i].player]);

        switch
            PLACE_ZONE(cards[i].zone) {
                case ZONE_FIELD:
                    SetDuelScreenState(32, CardIdToNumber(cards[i].id));
                case ZONE_SPELL_TRAP:
                    if (cards[i].face_up) SetCardFlagAt(location, CARD_FLAG_ACTIVATED);
                    else SetCardFlagAt(location, CARD_FLAG_SET_CARD_READY);
                case ZONE_MONSTER:
                    RemoveLocationFromDeck(location);
                    LOCATION_U8_CARD(location).zone = cards[i].zone;
                    LOCATION_U8_CARD(location).zone_index = cards[i].zone_index;
                    LOCATION_U8_CARD(location).face_up = cards[i].face_up;
                    LOCATION_U8_CARD(location).defense_position = cards[i].defense_position;
                    DUEL_FIELD->select.field[LOCATION_U8_CARD(location).zone >> 7]
                                            [PLACE_ZONE(LOCATION_U8_CARD(location).zone) +
                                             LOCATION_U8_CARD(location).zone_index] = location;
                    break;
                case ZONE_GRAVEYARD:
                    RemoveLocationFromDeck(location);
                    AddCardToGraveyard(location);
                    break;
                case ZONE_REMOVED:
                    RemoveLocationFromDeck(location);
                    AddCardToRemoved(location);
                    break;
                case ZONE_HAND:
                    RemoveLocationFromDeck(location);
                    AddCardToHand(LOCATION_PLAYER(cards[i].zone), location);
                    break;
            }
        used[cards[i].player]++;
    }
}
