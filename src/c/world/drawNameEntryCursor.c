#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

/* draws the cursor of the name entry: on a letter, a page or a button */
void DrawNameEntryCursor(void) {
    u32 priority = 3;
    u16 y, x;

    switch (NAME_ENTRY_SCREEN->unk_2_0) {
        case 0:
            x = NAME_ENTRY_SCREEN->column * 8 + 56;
            if (NAME_ENTRY_SCREEN->column > 9) x += 8;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case 1:
            x = NAME_ENTRY_SCREEN->column * 16 + 56;
            if (NAME_ENTRY_SCREEN->column > 4) x += 8;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case 2:
            x = NAME_ENTRY_SCREEN->column * 88 + 56;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case 3:
            x = (NAME_ENTRY_SCREEN->unk_0_2 - 1) * 31 + 168;
            y = 136;
            break;
        case 4:
        case 5:
            priority = 1;
            x = 4;
            y = 64;
            break;
    }
    ObjAnimeDraw(&ScreenWork.objects[1], x | y << 16, 0, priority);
}
