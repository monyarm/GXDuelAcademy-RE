#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, u32 flag);
s32 F_0801231C(u32 location, u32 card, u32, u32 zones);
s32 F_08010C78(u32 player, u16 card, s32 exclude);
s32 CountCardInZones(u32 card, s32 exclude, u32 players, u32 zones, s32 states, s32 a5);

/* 1 if the player may change the battle position of a monster */
s32 CanChangePosition(s32 location) {
    s32 side = LOCATION_PLAYER(location);
    s32 player = LOCATION_PLAYER(Duelist[side].cards[LOCATION_SLOT(location)].zone);
    s32 owner = player;

    if (TestCardFlagAt(location, CARD_FLAG_SUMMONED_THIS_TURN)) return 0;
    if (TestCardFlagAt(location, CARD_FLAG_UNK_9)) return 0;
    if (Duelist[player].unk_2AA4_3) return 0;
    if (F_0801231C(location, CARD_SPELLBINDING_CIRCLE, 1, 8)) return 0;
    if (F_0801231C(location, CARD_SHADOW_SPELL, 1, 8)) return 0;
    if (F_0801231C(location, CARD_NIGHTMARE_WHEEL, 1, 8)) return 0;
    if (CountCardInZones(CARD_THOUSAND_EYES_RESTRICT, location, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1))
        return 0;
    if (F_08010C78(OPPONENT(owner), CARD_ORD_5726, LOCATION_NONE)) return 0;
    return 1;
}
