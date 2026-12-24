#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void FreeExamCardText(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < 7; i++) FreeSprite(screen->card_text_sprites[i]);
    screen->show_card_text = 0;
    screen->unk_544_4 = 0;
}
