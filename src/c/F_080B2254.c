#include "global.h"
#include "structs/CardListScreen.h"

/* the next entry the menu shows after the chosen one, going around */
u32 F_080B2254(void) {
    s32 i = 1;
    struct CardListScreen *screen = &CardListScreen;

    for (; i < 16; i++) {
        u16 entry = (screen->menu_entry + i) % 16;

        if ((screen->menu_entries >> entry) & 1) return entry;
    }
    return screen->menu_entry;
}
