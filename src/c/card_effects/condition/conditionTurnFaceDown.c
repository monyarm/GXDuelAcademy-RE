#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionTurnFaceDown(struct CardEffectArgs *args, u32 target) {
    enum Phase phase;
    if (DUEL_FIELD->select.turn_player != args->player) return 0;
    phase = DUEL_FIELD->select.phase;
    if (phase != PHASE_MAIN_1 && phase != PHASE_MAIN_2) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2)) return 0;
    return (u16)ConditionFaceUpMonster(args, target);
}
