#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevelBar(u32 x, u32 y, u32 index);

/* slides five rows out to the right one after the other, all but one */
void DrawPuzzleLevelBars(u16 frame, s32 except) {
    s32 i;

    for (i = 0; i < 5; i++) {
        u16 x = 0;
        u16 index = (TimedDuelScreen.first_entry + i) % TimedDuelScreen.entry_count;

        if (except != i) {
            if (frame > (5 - i) * 8) x = (frame - (5 - i) * 8) * 12;
        }
        if (x < 240) DrawPuzzleLevelBar(x, (u16)(24 + i * 24), index);
    }
}
