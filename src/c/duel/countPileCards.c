#include "global.h"
#include "game/field.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

u32 CountPileCards(s32 player, s32 zone) {
    switch (zone) {
        case ZONE_HAND:
            return Duelist[player].hand_count;
        case ZONE_DECK:
            return Duelist[player].deck_count;
        case ZONE_GRAVEYARD:
            return Duelist[player].graveyard_count;
        case ZONE_FUSION_DECK:
            return Duelist[player].fusion_deck_count;
        case ZONE_REMOVED:
            return Duelist[player].removed_count;
    }
    return 0;
}
