#include "global.h"
#include "structs/CommandMenu.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

void DrawCommandMenu(void);
/* 1 chosen, -1 cancelled */
s32 CommandMenuKeys(void) {
    u16 keys = SysState.keys_pressed;

    DrawCommandMenu();
    if (keys & KEY_UP) {
        while (!(DuelState.commands >> ++DuelState.command & 1));
    }
    if (keys & KEY_DOWN) {
        while (!(DuelState.commands >> --DuelState.command & 1));
    }
    if (keys & KEY_B) {
        DuelState.command = 0;
        CommandMenu.closing_step = 1;
        return -1;
    }
    if (keys & KEY_A) return 1;
    return 0;
}
