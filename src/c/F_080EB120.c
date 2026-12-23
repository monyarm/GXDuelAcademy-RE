#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080EAFB0(u16 shown);
void F_080EB064(u16 shown);

/* draws the list of the puzzles as its step needs it */
void F_080EB120(void) {
    switch (TimedDuelScreen.puzzle_step) {
        case 0:
        case 5:
            F_080EAFB0(0);
            break;
        case 1:
            F_080EAFB0(1);
            break;
        case 4:
            F_080EB064(1);
            break;
    }
}
