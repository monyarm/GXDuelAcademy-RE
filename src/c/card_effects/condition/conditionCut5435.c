#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5435 (Call of the Mummy); names from the Konami card id (YGOPRODeck)
s32 ConditionCut5435(struct CardEffectArgs *args, u32 a1) {
    s32 i;
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_HAND) return 1;
    if (!ConditionCanActivate(args, a1)) return 0;
    if (CountMonsters(args->player) > 0) return 0;
    if (!CountEmptyFieldSlots(args->player)) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        u32 card = LOCATION_CARD(Duelist[args->player].hand[i]).card;
        if (CARD_STATS_RACE(card_stats[card]) == TYPE_ZOMBIE) return 1;
    }
    return 0;
}

/* the chained card destroys a Spell or Trap (no caller found) */
s32 ConditionSpellTrapDestroyed(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (!chained) return 0;
    switch (card_number_to_id[LOCATION_CARD(chained->location).card]) {
        case CARD_REMOVE_TRAP:
        case CARD_DE_SPELL:
        case CARD_MYSTICAL_SPACE_TYPHOON:
        case CARD_ORD_4940:
        case CARD_ORD_4941:
        case CARD_DUST_TORNADO:
            return 1;
    }
    return 0;
}
