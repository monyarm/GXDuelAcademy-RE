#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void InitNameEntryScreen(void);

s32 OpenNameEntry(void) {
    FastClearMemory(&ScreenWork, sizeof(ScreenWork));
    if (IS_JAPANESE_ROM()) {
        NAME_ENTRY_SCREEN->page = 0;
        NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_WIDE_LETTER;
    } else {
        NAME_ENTRY_SCREEN->cursor = NAME_CURSOR_LETTER;
    }
    InitNameEntryScreen();
    return 1;
}
