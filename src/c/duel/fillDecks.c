#include "global.h"
#include "game/bg.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"

void InitDuelCard(s32 player, s32 slot);
void SetCardEffectFlags(u32 location, u32 settings);
u32 GetCardEffectFlags(u32 card);
void F_0800FA38(s32 player, s32 index, u8 location);
void F_0800FBDC(s32 player, s32 index, u8 location);

/* puts a duelist's cards into their Deck and Fusion Deck, with the activation settings of each */
void FillDecks(s32 player) {
    s32 i;

    FastClearMemory(Duelist[player].deck, sizeof Duelist[player].deck);
    FastClearMemory(Duelist[player].fusion_deck, sizeof Duelist[player].fusion_deck);
    Duelist[player].deck_count = 0;
    Duelist[player].fusion_deck_count = 0;
    for (i = 0; i < Duelist[player].slots_used; i++) {
        s32 location = ((player & 1) << 7 & LOCATION_PLAYER_BIT) | LOCATION_SLOT(i);
        u32 card = LOCATION_CARD(location).card;
        u32 stats;

        InitDuelCard(player, i);
        if (player == 0) {
            u32 index = card - 1;

            SetCardEffectFlags(location, SaveData.cards[index].effect_flags);
        } else SetCardEffectFlags(location, GetCardEffectFlags(card));
        stats = card_stats[card];
        if (CARD_STATS_RACE(stats) <= 20 && CARD_STATS_CATEGORY(stats) == 2)
            F_0800FA38(player, Duelist[player].fusion_deck_count, location);
        else F_0800FBDC(player, Duelist[player].fusion_deck_count, location);
    }
}
