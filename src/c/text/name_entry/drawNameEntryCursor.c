#include "global.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

/* on a letter, a page or a button */
void DrawNameEntryCursor(void) {
    u32 priority = 3;
    u16 y, x;

    switch (NAME_ENTRY_SCREEN->cursor) {
        case NAME_CURSOR_LETTER:
            x = NAME_ENTRY_SCREEN->column * 8 + 56;
            if (NAME_ENTRY_SCREEN->column > 9) x += 8;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case NAME_CURSOR_WIDE_LETTER:
            x = NAME_ENTRY_SCREEN->column * 16 + 56;
            if (NAME_ENTRY_SCREEN->column > 4) x += 8;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case NAME_CURSOR_WORD:
            x = NAME_ENTRY_SCREEN->column * 88 + 56;
            y = NAME_ENTRY_SCREEN->row * 16 + 32;
            break;
        case NAME_CURSOR_BUTTON:
            x = (NAME_ENTRY_SCREEN->button - 1) * 31 + 168;
            y = 136;
            break;
        case NAME_CURSOR_PAGE_WHEEL:
        case NAME_CURSOR_TURNING_WHEEL:
            priority = 1;
            x = 4;
            y = 64;
            break;
    }
    ObjAnimeDraw(&NAME_ENTRY_SCREEN->objects[1], POSITION(x, y), 0, priority);
}
