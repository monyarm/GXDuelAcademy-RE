#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* 1 at the end */
s32 SpreadExamChoices(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;
    u32 count = CreateSprites(NULL, 0, 0x50005, 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++) {
        s32 gap = Div(240 - screen->choice_count * 40, screen->choice_count + 1);
        s32 x = Div((gap + (gap + 40) * i - 100) * screen->timer, 10) + 100;

        if (screen->timer == 0) {
            for (j = 0; j < count; j++) SHOW_SPRITE(screen->choice_sprites[i][j]);
        }
        MoveSprites(screen->choice_sprites[i], count, POSITION((u16)x, 90));
    }
    if (++screen->timer > 10) done = 1;
    return done;
}
