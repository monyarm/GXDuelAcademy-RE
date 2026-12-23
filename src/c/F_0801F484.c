#include "global.h"
#include "structs/Duelist.h"

s32 F_0801F400(void);

/* who would have at most 2665 life points: 2 the player, 1 the opponent, 0 neither */
s32 F_0801F484(void) {
    s32 gain = F_0801F400();
    s32 own = Duelist[0].life_points;
    s32 opponent = Duelist[1].life_points;

    own += gain;
    opponent -= gain;
    if (own <= 2665) return 2;
    if (opponent <= 2665) return 1;
    return 0;
}
