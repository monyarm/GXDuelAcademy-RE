#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u32 GetFieldSpell(void);
u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);

/* Archlord Zerato: a face-up Warrior of Zera to Tribute while The Sanctuary in the Sky is in play */
s32 CanSummonArchlordZerato(u32 player) {
    s32 i;
    u8 location;

    if (GetFieldSpell() != CARD_THE_SANCTUARY_IN_THE_SKY) return 0;
    SWITCH_CARDS_IN_ZONES(i, location, player, ZONE_MONSTER, ZONE_MONSTER + 4) {
        case CARD_WARRIOR_OF_ZERA:
            if (CanTributeCard(location, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_NONE) &&
                LOCATION_U8_CARD(location).face_up)
                return 1;
    }
    return 0;
}
