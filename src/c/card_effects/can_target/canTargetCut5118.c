#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5118 (De-Fusion); names from the Konami card id (YGOPRODeck)
s32 CanTargetCut5118(struct CardEffectArgs *args, u16 target) {
    u32 player = (u8)target;
    s32 slot = HIGH_BYTE(target);
    u16 card = GetMonsterCardNumber(player, slot);
    if (slot > 4 || !card || !IsMonsterFaceUp(player, slot)) return 0;
    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    if (CARD_STATS_CATEGORY(card_stats[card]) != CATEGORY_FUSION) return 0;
    return 1;
}
