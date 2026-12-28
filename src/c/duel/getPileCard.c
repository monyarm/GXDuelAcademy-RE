#include "global.h"
#include "game/field.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

u32 GetPileCard(s32 player, s32 zone, s32 index) {
    switch (zone) {
        case ZONE_HAND:
            return Duelist[player].hand[index];
        case ZONE_DECK:
            return Duelist[player].deck[index];
        case ZONE_GRAVEYARD:
            return Duelist[player].graveyard[index];
        case ZONE_FUSION_DECK:
            return Duelist[player].fusion_deck[index];
        case ZONE_REMOVED:
            return Duelist[player].removed[index];
    }
    return LOCATION_NONE;
}
