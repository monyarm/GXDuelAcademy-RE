#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// used only by cut card 5851 (Big Burn); names from the Konami card id (YGOPRODeck)
s32 ConditionCut5851(struct CardEffectArgs *args, struct CardEffectArgs *chained) {
    if (!chained) return 0;
    if (chained->player == args->player) return 0;
    switch (card_number_to_id[LOCATION_CARD(chained->location).card]) {
        case 0x1480:
        case CARD_BACKUP_SOLDIER:
        case CARD_BACKUP_SOLDIER - 108:
        case CARD_BACKUP_SOLDIER - 111:
        case 0x133B:
        case CARD_THE_SHALLOW_GRAVE:
        case CARD_THE_SHALLOW_GRAVE + 1:
        case CARD_THE_SHALLOW_GRAVE + 24:
        case CARD_SOUL_RESURRECTION:
        case CARD_AUTONOMOUS_ACTION_UNIT:
        case CARD_AUTONOMOUS_ACTION_UNIT - 240:
        case 0x16C2:
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT:
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT + 68:
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT + 69:
            return 1;
    }
    return 0;
}
