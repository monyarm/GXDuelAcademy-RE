#include "global.h"
#include "structs/CardListScreen.h"

/* before the chosen one, going around */
u32 GetPreviousShownMenuEntry(void) {
    s32 i = 1;
    struct CardListScreen *screen = &CardListScreen;

    for (; i < 16; i++) {
        u16 entry = (screen->menu_entry - i + 16) % 16;

        if ((screen->menu_entries >> entry) & 1) return entry;
    }
    return screen->menu_entry;
}
