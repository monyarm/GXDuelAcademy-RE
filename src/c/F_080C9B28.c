#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelTiers(u16 shown);
void DrawTimedDuels(u16 shown);

/* draws the list of the timed duels as its step needs it */
void F_080C9B28(void) {
    switch (TIMED_DUEL_SELECT->list_step) {
        case 0:
        case 5:
            DrawTimedDuelTiers(0);
            break;
        case 1:
            DrawTimedDuelTiers(1);
            break;
        case 4:
            DrawTimedDuels(1);
            break;
    }
}
