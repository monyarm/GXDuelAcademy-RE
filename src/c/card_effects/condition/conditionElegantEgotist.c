#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionElegantEgotist(struct CardEffectArgs *args, s32 a1) {
    s32 count = 0;
    if ((u16)ConditionOnSummon(args, a1)) {
        count = CountCardInZones(CARD_HARPIE_LADY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) +
                CountCardInZones(CARD_CYBER_HARPIE_LADY, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) +
                CountCardInZones(CARD_HARPIE_LADY_1, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) +
                CountCardInZones(CARD_HARPIE_LADY_2, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) +
                CountCardInZones(CARD_HARPIE_LADY_3, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0);
        if (count != 0) return (u16)ConditionDeckHasMatch(args, a1);
    }
    return 0;
}
