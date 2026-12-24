#include "global.h"

extern u32 ui_pack_buttons;
extern u32 ui_pack_buttons_pal;
extern u32 ui_pack_ui_pack_digits;
extern u32 ui_pack_ui_pack_digits_pal;
extern u32 ui_pack_ui_pack_icons;
extern u32 ui_pack_ui_pack_icons_pal;
extern u32 ui_password_ui_password_digits_pal_main;
extern u32 ui_ui_elements;

void LoadShopPackSprites(void) {
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 96, &ui_pack_ui_pack_icons_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 2048, &ui_pack_ui_pack_icons, 12, 2);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 32, &ui_password_ui_password_digits_pal_main, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 512, &ui_ui_elements, 16, 6);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 64, &ui_pack_ui_pack_digits_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 32, &ui_pack_ui_pack_digits, 10, 2);
    LoadDataInWordChuncks(&OBJ_PLTT, &ui_pack_buttons_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 4096, &ui_pack_buttons, 18, 4);
}
