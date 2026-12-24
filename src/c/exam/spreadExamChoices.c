#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

u32 F_080A8194(struct ObjWindowPiece **sprites, u32 position, u32 size, u32 tile, u32);
void MoveSprites(struct ObjWindowPiece **sprites, u32 count, u32 position);

/* the exam's choices spread out from the screen's side to their places; returns 1 at the end */
s32 SpreadExamChoices(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    s32 done = 0;
    u32 count = F_080A8194(NULL, 0, 0x50005, 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++) {
        s32 gap = Div(240 - screen->choice_count * 40, screen->choice_count + 1);
        s32 x = Div((gap + (gap + 40) * i - 100) * screen->unk_8, 10) + 100;

        if (screen->unk_8 == 0) {
            for (j = 0; j < count; j++) screen->choice_sprites[i][j]->flags &= ~0x300;
        }
        MoveSprites(screen->choice_sprites[i], count, (u16)x | 90 << 16);
    }
    if (++screen->unk_8 > 10) done = 1;
    return done;
}
