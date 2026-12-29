#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);
u16 ConditionDeckHasMatch(struct CardEffectArgs *args, u32 target);

s32 ConditionRecycle(struct CardEffectArgs *args, u32 target) {
    if (TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED) &&
        PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        LOCATION_CARD(args->location).face_up) {
        if (DUEL_FIELD->select.turn_player != args->player) return 0;
        if (IsOutsideStandbyPhase()) return 0;
        if (!CanPayLifePoints(args->player, args->location, 300)) return 0;
        return ConditionDeckHasMatch(args, target);
    }
    return 1;
}
