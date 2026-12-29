#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/UnionPartners.h"

s32 FindUnionPartners(s32 location);
s32 FindEquippedUnion(s32 location);
s32 FindEmptySpellTrapZone(s32 player);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);

s32 CanEquipUnionMonster(s32 player, s32 location, s32 target) {
    s32 i = FindUnionPartners(location);

    if (i == -1) return 0;
    if ((LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT) !=
        (LOCATION_CARD(target).zone & LOCATION_PLAYER_BIT))
        return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] != union_partners[i].partners[0] &&
        card_number_to_id[LOCATION_CARD(target).card] != union_partners[i].partners[1])
        return 0;
    if (PLACE_ZONE(LOCATION_CARD(target).zone) != ZONE_MONSTER || !LOCATION_CARD(target).face_up) return 0;
    if (FindEquippedUnion(target) != LOCATION_NONE || FindEmptySpellTrapZone(player) == -1) return 0;
    if (!TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) return 0;
    return 1;
}
