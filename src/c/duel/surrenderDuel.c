#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* player 0 gives up */
void SurrenderDuel(void) {
    Duelist[0].life_points = 0;
    QueueActionParams(ACTION_SHOW_SURRENDER, 1, 0);
}
