#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);

s32 ConditionSenriEye(struct CardEffectArgs *args) {
    s32 new_var;

    if ((u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED) &&
        LOCATION_SLOT(LOCATION_CARD(args->location).zone) == 5 && LOCATION_CARD(args->location).face_up) {
        if (!(DUEL_FIELD->select.turn_player == args->player)) return 0;
        new_var = !(DUEL_FIELD->select.phase == PHASE_STANDBY);
        if (new_var) return 0;
        if (!(CanPayLifePoints(args->player, args->location, 100))) return 0;
        if (!(Duelist[1 - args->player].deck_count != 0)) return 0;
    }
    return 1;
}
