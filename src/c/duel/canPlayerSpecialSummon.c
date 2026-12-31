#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* false after a summon ban and while Jowgen the Spiritualist or The Last Warrior from Another
   Planet is face-up */
s32 CanPlayerSpecialSummon(u32 player) {
    if (!(Duelist[player].summon_limits & SUMMON_LIMIT_SPECIAL) &&
        !CountFaceUpInZones(CARD_JOWGEN_THE_SPIRITUALIST, PLAYER_MASK_BOTH,
                            ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP, 1) &&
        !CountFaceUpInZones(CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET, PLAYER_MASK_BOTH,
                            ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP, 1))
        return 1;
    return 0;
}
