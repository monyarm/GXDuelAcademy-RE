#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 Div(s32 a, s32 b);

/* moves the row of pictures apart from x = 100 to their places in 10 frames; 1 when they are there */
u32 SpreadChoicePictures(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u16 done = 0;
    u32 pieces = CreateSprites(0, 0, 0x50005, 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++) {
        s32 x = Div(240 - screen->choice_count * 40, screen->choice_count + 1);

        x += i * (x + 40);
        x -= Div((x - 100) * screen->timer, 10);
        MoveSprites(screen->choice_sprites[i], pieces, POSITION((u16)x, 90));
    }
    screen->timer++;
    if (screen->timer > 10) {
        for (j = 0; j < pieces; j++) HIDE_SPRITE(screen->choice_sprites[i][j]);
        done = 1;
    }
    return done;
}
