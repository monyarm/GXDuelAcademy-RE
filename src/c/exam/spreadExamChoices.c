#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* 1 at the end */
s32 SpreadExamChoices(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    s32 done = 0;
    u32 count = CreateSprites(NULL, 0, 0x50005, 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++) {
        s32 gap = Div(240 - screen->choice_count * 40, screen->choice_count + 1);
        s32 x = Div((gap + (gap + 40) * i - 100) * screen->unk_8, 10) + 100;

        if (screen->unk_8 == 0) {
            for (j = 0; j < count; j++) SHOW_SPRITE(screen->choice_sprites[i][j]);
        }
        MoveSprites(screen->choice_sprites[i], count, (u16)x | 90 << 16);
    }
    if (++screen->unk_8 > 10) done = 1;
    return done;
}
