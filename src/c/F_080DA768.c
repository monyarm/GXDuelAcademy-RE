#include "global.h"
#include "structs/EndingScreen.h"

void F_080DA6AC(void);

void F_080DA768(void) {
    if (EndingScreen.unk_6++ % 6u == 0) F_080DA6AC();
    if (EndingScreen.unk_5 & 1) {
        EndingScreen.unk_E++;
        REG_BG0VOFS = EndingScreen.unk_E >> 2;
    }
}
