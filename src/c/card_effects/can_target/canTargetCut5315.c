#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5315 (Double Snare); names from the Konami card id (YGOPRODeck)
s32 CanTargetCut5315(struct CardEffectArgs *args, u16 target) {
    u32 player = (u8)target;
    s32 slot = target >> 8;
    u32 card = (u16)GetMonsterCardNumber(player, slot);
    if (card > card_total_number || !card || !IsMonsterFaceUp(player, slot)) return 0;
    switch (card_number_to_id[card]) {
        case CARD_ROYAL_DECREE:
        case CARD_ROYAL_DECREE - 108:
        case CARD_ORD_5338:
        case CARD_ORD_5342:
            return 1;
    }
    return 0;
}
