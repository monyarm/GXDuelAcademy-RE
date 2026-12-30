#include "global.h"
#include "game/title_screen.h"

void LoadTitleScreen(void);

u16 ShowTitleMenu(void) {
    s32 i;

    LoadTitleScreen();
    REG_DISPCNT |= DISPCNT_BG3 | DISPCNT_OBJ;
    if (TITLE_SCREEN->menu_shown) {
        REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2;
        REG_BG2VOFS = 256;
        LOAD_MENU_SPRITES()
        SHOW_FIRST_CHOICE();
    }
    return 1;
}
