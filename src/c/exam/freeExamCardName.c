#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void FreeExamCardName(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < 7; i++) FreeSprite(screen->card_name_sprites[i]);
    screen->show_card_name = 0;
    screen->card_name_shown = 0;
}
