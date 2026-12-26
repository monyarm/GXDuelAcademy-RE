#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 HalfRoundedUp(s32 value);
void GainLifePoints(s32 player, s32 points);

/* the opponent of the equipped monster's controller gains half its ATK */
s32 HalveAtkForOpponent(struct CardEffectArgs *args) {
    u16 target = LOCATION_CARD(args->location).link_target;

    if (args->negated || target == LOCATION_NONE) return 0;
    if PLACE_ZONE (LOCATION_CARD(target).zone) return 0;
    if (LOCATION_CARD(target).face_up) {
        s32 player = OPPONENT(LOCATION_PLAYER(LOCATION_CARD(target).zone));

        GainLifePoints(player, HalfRoundedUp(LOCATION_CARD(target).atk));
    }
    return 0;
}
