#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 FreeExamPictureStep(void) {
    struct ExamScreen *screen = (struct ExamScreen *)SysState.exam_screen;
    u32 i;

    for (i = 0; i < screen->picture_sprite_count; i++) FreeSprite(screen->picture_sprites[i]);
    return 1;
}
