#include "global.h"
#include "structs/MapMenu.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/ScreenWork.h"

extern const u8 ui_title_menu_buttons_layout[];
void F_080E88F8(void);

/* shows the title screen's menu */
u16 ShowTitleMenu(void) {
    s32 i;

    F_080E88F8();
    REG_DISPCNT |= DISPCNT_BG3 | DISPCNT_OBJ;
    if (TITLE_SCREEN->menu_shown) {
        REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2;
        REG_BG2VOFS = 256;
        for (i = 0; i < 3; i++) {
            struct ObjAnime *object = &TITLE_SCREEN->objects[i];

            ObjAnimeInit(object, ui_title_menu_buttons_layout, OBJ_TILE_PALETTE(512, 0), 1);
            ObjAnimeSetAnim(object, i, 1);
            object->tiles_2d = 1;
            object->piece_palettes = 1;
        }
        if (TITLE_SCREEN->has_save == 1) {
            ObjAnimeSetAnim(&TITLE_SCREEN->objects[0], IS_JAPANESE_ROM() ? 2 : 6, 1);
            ObjAnimeSetAnim(&TITLE_SCREEN->objects[1], IS_JAPANESE_ROM() ? 3 : 7, 1);
        } else ObjAnimeSetAnim(&TITLE_SCREEN->objects[0], IS_JAPANESE_ROM() ? 1 : 5, 1);
    }
    return 1;
}
