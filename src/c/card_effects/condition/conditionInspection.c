#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 CanPayLifePoints(u32 player, u32 location, u32 amount);

s32 ConditionInspection(struct CardEffectArgs *args) {
    if (TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED) &&
        PLACE_ZONE(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP &&
        LOCATION_CARD(args->location).face_up) {
        if (DUEL_FIELD->select.turn_player == args->player) return 0;
        if (IsOutsideStandbyPhase()) return 0;
        if (!CanPayLifePoints(args->player, args->location, 500)) return 0;
        if (Duelist[1 - args->player].hand_count == 0) return 0;
    }
    return 1;
}
