#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/ScreenWork.h"

void ObjAnimeDraw(struct ObjAnime *obj, u32 position, u32 flip, u32 priority);

/* the cursor of the name entry's keyboard */
void DrawKeyboardCursor(void) {
    u16 x, y;

    switch (NAME_ENTRY_SCREEN->unk_2_0) {
        case 0:
            x = NAME_ENTRY_SCREEN->column * 8 + 16;
            y = NAME_ENTRY_SCREEN->row * 16 + 48;
            break;
        case 3:
            x = (NAME_ENTRY_SCREEN->unk_0_2 - 1) * 32 + 160;
            y = 121;
            break;
    }
    ObjAnimeDraw(&ScreenWork.objects[1], x | (y << 16), 0, 3);
}
