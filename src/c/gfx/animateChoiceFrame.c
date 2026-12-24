#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 Div(s32 a, s32 b);
void ShowChoiceInColor(u32 n);
void MoveSprites(void *sprites, u32 count, u32 position);

/* moves the four corners of the frame to the choice made and lets its colours go round */
void AnimateChoiceFrame(u16 has_cards) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u16 *palette = (u16 *)&OBJ_PLTT + 16;
    u16 first;
    u32 i;

    if (screen->unk_544_2) {
        s32 passed = screen->unk_4D2 - --screen->unk_4D0;

        screen->unk_4C4 =
            screen->unk_4C8 + Div((screen->unk_4CC - screen->unk_4C8) * passed, screen->unk_4D2);
        screen->unk_4C6 =
            screen->unk_4CA + Div((screen->unk_4CE - screen->unk_4CA) * passed, screen->unk_4D2);
        if (screen->unk_4D0 == 0) {
            if (has_cards == 1) ShowChoiceInColor(screen->choice);
            screen->unk_4D2 = 0;
            screen->unk_4D0 = 0;
            screen->unk_544_2 = 0;
            screen->unk_544_3 = 1;
        }
    }
    MoveSprites(screen->arrows, 4, screen->unk_4C4 | screen->unk_4C6 << 16);
    first = palette[8];
    for (i = 8; i <= 14; i++) palette[i] = palette[i + 1];
    palette[15] = first;
}
