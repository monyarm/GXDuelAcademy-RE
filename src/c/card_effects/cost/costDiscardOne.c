#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CostDiscardOne(struct CardEffectArgs *args) {
    s32 count = 1;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_XYZ_DRAGON_CANNON:
        case CARD_LIGHTNING_VORTEX:
        case CARD_MAGIC_JAMMER:
        case CARD_MAGIC_JAMMER - 6:
        case CARD_RAIGEKI_BREAK:
        case CARD_RAIGEKI_BREAK - 204:
        case CARD_RAIGEKI_BREAK - 2:
        case 0x15AD:
        case 0x15B1:
        case CARD_ORD_5729:
        case CARD_ORD_5729 - 101:
        case CARD_ORD_5729 - 103:
        case CARD_ORD_5729 - 104:
        case CARD_TRIBE_INFECTING_VIRUS:
        case CARD_TRIBE_INFECTING_VIRUS + 67:
        case CARD_A_FEATHER_OF_THE_PHOENIX:
        case CARD_A_FEATHER_OF_THE_PHOENIX - 53:
        case CARD_A_FEATHER_OF_THE_PHOENIX - 49:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT + 100:
            count = 1;
            break;
        case CARD_FINAL_DESTINY + 5:
            count = 2;
            break;
        case CARD_FINAL_DESTINY:
            count = 5;
            break;
    }
    if (count > 0) PromptDiscard(args->player, count, 0, 0);
    return 1;
}
