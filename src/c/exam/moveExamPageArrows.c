#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

#define HIDE(object) ((object)->flags |= 0x200)
#define SHOW(object) ((object)->flags &= ~0x300)

/* the exam's page arrows: hidden at either end, swinging outwards */
void MoveExamPageArrows(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;
    s32 x;

    if (screen->choice == 0 || screen->unk_544_2) HIDE(screen->arrows[0]);
    else SHOW(screen->arrows[0]);
    if (screen->choice == screen->choice_count - 1 || screen->unk_544_2) HIDE(screen->arrows[1]);
    else SHOW(screen->arrows[1]);
    screen->unk_4D0++;
    for (i = 0, x = 8; i <= 1; x += 224, i++) {
        s32 offset = Div(screen->unk_4D0 * 8, screen->unk_4D2);

        if (i == 0) offset = -offset;
        screen->arrows[i]->x = x + offset;
    }
    if (screen->unk_4D0 >= screen->unk_4D2) screen->unk_4D0 = 0;
}
