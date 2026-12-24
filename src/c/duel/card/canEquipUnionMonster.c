#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

struct UnionPartners
{
    u16 monster; /* a card id */
    u16 partners[2];
    u16 unk_6;
};
extern const struct UnionPartners union_partners[];
s32 FindUnionPartners(s32 location);
s32 F_0806178C(s32 location);
s32 F_08011120(s32 player);
u16 TestCardFlagAt(u32 location, u32 flag);

/* 1 when a Union Monster can be equipped to a monster */
s32 CanEquipUnionMonster(s32 player, s32 location, s32 target) {
    s32 i = FindUnionPartners(location);

    if (i == -1) return 0;
    if ((LOCATION_CARD(location).zone & 128) != (LOCATION_CARD(target).zone & 128)) return 0;
    if (card_number_to_id[LOCATION_CARD(target).card] != union_partners[i].partners[0] &&
        card_number_to_id[LOCATION_CARD(target).card] != union_partners[i].partners[1])
        return 0;
    if ((LOCATION_CARD(target).zone & 127) != ZONE_MONSTER || !LOCATION_CARD(target).face_up) return 0;
    if (F_0806178C(target) != LOCATION_NONE || F_08011120(player) == -1) return 0;
    if (!TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) return 0;
    return 1;
}
