#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080C9A50(u16 shown);
void F_080C9AB4(u16 shown);

/* draws the list of the timed duels as its step needs it */
void F_080C9B28(void) {
    switch (TIMED_DUEL_SELECT->list_step) {
        case 0:
        case 5:
            F_080C9A50(0);
            break;
        case 1:
            F_080C9A50(1);
            break;
        case 4:
            F_080C9AB4(1);
            break;
    }
}
