#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void ShowExamPicture(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < screen->picture_sprite_count; i++) SHOW_SPRITE(screen->picture_sprites[i]);
}
