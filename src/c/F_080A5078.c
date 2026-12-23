#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A5014(void);

/* scrolls by a pixel, drawing the row that comes into view */
void F_080A5078(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    s32 row;

    screen->unk_56 += 16;
    screen->unk_52 = (screen->unk_56 >> 4) & 0xFF;
    screen->unk_54 = 0;
    row = ((screen->unk_52 + 240) & 0xFF) >> 3;
    while (row == screen->unk_50) F_080A5014();
}
