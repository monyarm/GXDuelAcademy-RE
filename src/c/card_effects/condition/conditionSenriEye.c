#include "global.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);

s32 ConditionSenriEye(struct CardEffectArgs *args) {
    if (TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED) &&
        PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        LOCATION_CARD(args->location).face_up) {
        if (DUEL_FIELD->select.turn_player != args->player) return 0;
        if (IsOutsideStandbyPhase()) return 0;
        if (!CanPayLifePoints(args->player, args->location, 100)) return 0;
        if (Duelist[OPPONENT(args->player)].deck_count == 0) return 0;
    }
    return 1;
}
