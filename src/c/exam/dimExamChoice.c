#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void SetSpritesTile(void *, u32, u32);

void DimExamChoice(u32 n) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 value = CreateSprites(0, 0, 0x50005, 0, 0x2000);

    n = screen->choice_count - 1 > n ? n : screen->choice_count - 1;
    SetSpritesTile(screen->choice_sprites[n], value, exam_choice_tiles.dimmed[n] >> 1);
}
