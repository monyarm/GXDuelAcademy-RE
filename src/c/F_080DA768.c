#include "global.h"
#include "structs/EndingScreen.h"

void DrawEndingTurningCard(void);

void F_080DA768(void) {
    if (EndingScreen.unk_6++ % 6u == 0) DrawEndingTurningCard();
    if (EndingScreen.unk_5 & 1) {
        EndingScreen.unk_E++;
        REG_BG0VOFS = EndingScreen.unk_E >> 2;
    }
}
