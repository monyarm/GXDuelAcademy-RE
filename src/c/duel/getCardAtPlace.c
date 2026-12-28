#include "global.h"
#include "game/field.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

u8 GetCardAtPlace(u16 place) {
    u32 player = LOCATION_PLAYER((u8)place);
    s32 zone = LOCATION_SLOT((u8)place);
    u32 index = LOCATION_SLOT(PLACE_INDEX(place));

    switch (zone) {
        case ZONE_HAND:
            if (index < Duelist[player].hand_count) return Duelist[player].hand[index];
            break;
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            return DUEL_FIELD->select.field[player][zone + index];
    }
    return LOCATION_NONE;
}
