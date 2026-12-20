#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionMonsterReborn(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (CountCardInZones(CARD_CALL_OF_THE_DARK, LOCATION_NONE, PLAYER_MASK_BOTH,
                         ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD, STATE_FACE_UP | STATE_ATTACK | STATE_UNK_8,
                         1) == 0) {
        result = (u16)ConditionGraveyardHasMonster(args, a1);
    } else {
        result = 0;
    }
    return result;
}
