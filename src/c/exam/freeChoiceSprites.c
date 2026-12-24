#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void FreeChoiceSprites(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 pieces = CreateSprites(0, 0, 5 | (5 << 16), 0, 0x2000);
    u32 i, j;

    for (i = 0; i < screen->choice_count; i++)
        for (j = 0; j < pieces; j++) FreeSprite(screen->choice_sprites[i][j]);
}
