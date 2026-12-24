#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 Div(s32 a, s32 b);
u32 F_080A8194(u32, u32, u32, u32, u32);
void MoveSprites(void *sprites, u32 count, u32 position);

/* moves the row of pictures apart from x = 100 to their places in 10 frames; 1 when they are there */
u32 SpreadChoicePictures(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u16 done = 0;
    u32 pieces = F_080A8194(0, 0, 0x50005, 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++) {
        s32 x = Div(240 - screen->choice_count * 40, screen->choice_count + 1);

        x += i * (x + 40);
        x -= Div((x - 100) * screen->unk_8, 10);
        MoveSprites(screen->choice_sprites[i], pieces, (u16)x | 90 << 16);
    }
    screen->unk_8++;
    if (screen->unk_8 > 10) {
        for (j = 0; j < pieces; j++) ((struct ObjWindowPiece *)screen->choice_sprites[i][j])->flags |= 0x200;
        done = 1;
    }
    return done;
}
