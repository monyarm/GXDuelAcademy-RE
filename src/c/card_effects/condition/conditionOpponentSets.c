#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* the opponent Sets a monster */
u32 ConditionOpponentSets(struct CardEffectArgs *args) {
    s32 location = args->unk_4;
    u32 zone, opponent;

    if (args->event != CARD_EFFECT_EVENT_MONSTER_SET) return 0;
    zone = LOCATION_CARD(location).zone;
    opponent = args->player;
    opponent ^= 1;
    if (zone != PLAYER_ZONE(opponent, ZONE_MONSTER)) return 0;
    if (LOCATION_CARD(location).face_up) return 0;
    return LOCATION_CARD(location).defense_position;
}
