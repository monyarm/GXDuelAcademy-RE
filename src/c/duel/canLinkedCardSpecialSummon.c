#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CanPlayerSpecialSummon(s32 player);
s32 CountEmptyFieldSlots(s32 player);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);

static inline u8 LinkTarget(s32 location) {
    return LOCATION_CARD(location).link_target;
}

/* a card in the Spell & Trap Zone linked to a face-up monster can use its effect to Special Summon */
s32 CanLinkedCardSpecialSummon(s32 player, s32 location) {
    s32 monster = LinkTarget(location);

    if (LOCATION_CARD(location).link_kind == CARD_LINK_UNION &&
        PLACE_ZONE(LOCATION_CARD(monster).zone) == ZONE_MONSTER &&
        PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_SPELL_TRAP && LOCATION_CARD(monster).face_up &&
        CanPlayerSpecialSummon(player) && CountEmptyFieldSlots(player))
        return TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    return 0;
}
