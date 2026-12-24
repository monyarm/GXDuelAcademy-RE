#include "global.h"
#include "structs/EndingScreen.h"

void DrawEndingTurningCard(void);

void UpdateEndingOnVBlank(void) {
    if (EndingScreen.turn_timer++ % 6u == 0) DrawEndingTurningCard();
    if (EndingScreen.scrolling) {
        EndingScreen.timer++;
        REG_BG0VOFS = EndingScreen.timer >> 2;
    }
}
