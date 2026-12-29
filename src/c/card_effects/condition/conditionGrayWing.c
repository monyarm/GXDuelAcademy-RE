#include "global.h"
#include "structs/Duelist.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "game/duel.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);

/* in the player's Main Phase 1, with a card in the hand to discard and this monster face-up */
s32 ConditionGrayWing(struct CardEffectArgs *args) {
    if (TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) return 0;
    if (DUEL_FIELD->select.turn_player != args->player) return 0;
    if (DUEL_FIELD->select.phase != PHASE_MAIN_1) return 0;
    if (Duelist[args->player].hand_count == 0) return 0;
    if (LOCATION_CARD(args->location).zone != PLAYER_ZONE(args->player, ZONE_MONSTER)) return 0;
    return LOCATION_CARD(args->location).face_up;
}
