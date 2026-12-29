#include "global.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "card_ids.h"
#include "characters.h"
#include "game/duel.h"
#include "game/random.h"

s32 PutOpponentCardOnDeckTop(enum CardId id);

/* swaps two random cards `rounds` times per card. In half of the duels against Jaden and Zane, cards of their best
   Fusion Monsters then go on top of the deck */
void ShuffleDeck(s32 player, s32 rounds) {
    s32 i;
    s32 found; /* never set: it holds what the caller left in its register */

    if (Duelist[player].deck_count == 0) return;
    rounds *= Duelist[player].deck_count;
    for (i = 0; i < rounds; i++) {
        s32 a = Random() % Duelist[player].deck_count;
        s32 b = Random() % Duelist[player].deck_count;

        if (a != b) {
            u8 card = Duelist[player].deck[a];

            Duelist[player].deck[a] = Duelist[player].deck[b];
            Duelist[player].deck[b] = card;
        }
    }
    for (i = 0; i < Duelist[player].deck_count; i++) {
        u16 location = Duelist[player].deck[i];

        LOCATION_CARD(location).zone = PLAYER_ZONE(player & 1, ZONE_DECK);
        LOCATION_CARD(location).zone_index = i;
    }
    if (SysState.duel_kind == DUEL_KIND_CHARACTER && Random() & 1) {
        switch (SysState.duel_opponent) {
            case CHARACTER_JADEN:
                PutOpponentCardOnDeckTop(CARD_POLYMERIZATION);
                PutOpponentCardOnDeckTop(CARD_ELEMENTAL_HERO_AVIAN);
                PutOpponentCardOnDeckTop(CARD_ELEMENTAL_HERO_BURSTINATRIX);
                PutOpponentCardOnDeckTop(CARD_SKYSCRAPER);
                if (found) break;
                if ((u16)PutOpponentCardOnDeckTop(CARD_RAIGEKI)) break;
                if ((u16)PutOpponentCardOnDeckTop(CARD_DARK_HOLE)) break;
                if ((u16)PutOpponentCardOnDeckTop(CARD_MIRROR_FORCE)) break;
                if ((u16)PutOpponentCardOnDeckTop(CARD_NEGATE_ATTACK)) break;
                PutOpponentCardOnDeckTop(CARD_POLYMERIZATION);
                break;
            case CHARACTER_ZANE:
                PutOpponentCardOnDeckTop(CARD_CYBER_DRAGON);
                PutOpponentCardOnDeckTop(CARD_CYBER_DRAGON);
                if (!PutOpponentCardOnDeckTop(CARD_POWER_BOND)) PutOpponentCardOnDeckTop(CARD_POLYMERIZATION);
                break;
        }
    }
}
