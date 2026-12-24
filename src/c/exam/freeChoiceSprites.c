#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void FreeChoiceSprites(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 pieces = CreateSprites(0, 0, 5 | (5 << 16), 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++)
        for (j = 0; j < pieces; j++) FreeSprite(screen->choice_sprites[i][j]);
}
