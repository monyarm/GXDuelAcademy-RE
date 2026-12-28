#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/ScreenWork.h"

void ObjAnimeDraw(struct ObjAnime *obj, u32 position, u32 flip, u32 priority);

void DrawKeyboardCursor(void) {
    u16 x, y;

    switch (NAME_ENTRY_SCREEN->cursor) {
        case NAME_CURSOR_LETTER:
            x = NAME_ENTRY_SCREEN->column * 8 + 16;
            y = NAME_ENTRY_SCREEN->row * 16 + 48;
            break;
        case NAME_CURSOR_BUTTON:
            x = (NAME_ENTRY_SCREEN->button - 1) * 32 + 160;
            y = 121;
            break;
    }
    ObjAnimeDraw(&NAME_ENTRY_SCREEN->objects[1], POSITION(x, y), 0, 3);
}
