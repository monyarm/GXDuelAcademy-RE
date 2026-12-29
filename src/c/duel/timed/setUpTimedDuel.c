#include "global.h"
#include "strings/duel_assertion_strings.h"
#include "game/place_deck_cards.h"
#include "structs/LinkMatch.h"
#include "structs/DuelProgress.h"

s32 GetTimedDuelSeconds(u32 duel);
void SetDuelTimers(s32 seconds);
void DebugPrintf(const char *format, ...);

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
    PLACE_DECK_CARDS(cards, count);
}
