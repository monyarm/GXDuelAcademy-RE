#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// name: low confidence, shared by Phoenix Wing Wind Blast; Spiritual Wind Art - Miyabi
s32 CanTargetOpponentCardToDeck(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if ((u16)TestCardFlagAt(target, CARD_FLAG_IN_CHAIN)) {
        s32 stays = 0;
        switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(target).card])) {
            case TYPE_TRAP:
            case TYPE_SPELL:
                switch ((s32)CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(target).card])) {
                    case 2:
                    case 3:
                    case 4:
                        stays = 1;
                        break;
                    default:
                        switch (card_number_to_id[LOCATION_CARD(target).card]) {
                            case CARD_ORD_5098:
                            case CARD_SWORDS_OF_REVEALING_LIGHT:
                            case CARD_ORD_4078:
                            case CARD_METALMORPH:
                            case CARD_ORD_5275:
                            case CARD_NIGHTMARES_STEELCAGE:
                            case CARD_RED_GADGET_STRONGHOLD:
                                stays = 1;
                        }
                }
        }
        if (!stays) return 0;
    }
    return (u16)CanTargetOpponentCards(args, target);
}
