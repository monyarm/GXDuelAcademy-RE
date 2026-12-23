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
        case CARD_KYCOO_THE_GHOST_DESTROYER:
        case CARD_BACKUP_SOLDIER:
        case CARD_GRAVEDIGGER_GHOUL:
        case CARD_MONSTER_REBORN:
        case CARD_ORD_4923:
        case CARD_THE_SHALLOW_GRAVE:
        case CARD_PREMATURE_BURIAL:
        case CARD_CALL_OF_THE_HAUNTED:
        case CARD_SOUL_RESURRECTION:
        case CARD_AUTONOMOUS_ACTION_UNIT:
        case CARD_AGIDO:
        case CARD_WITCH_DOCTOR_OF_CHAOS:
        case CARD_DARK_BLADE_THE_DRAGON_KNIGHT:
        case CARD_FULFILLMENT_OF_THE_CONTRACT:
        case CARD_RE_FUSION:
            return 1;
    }
    return 0;
}
