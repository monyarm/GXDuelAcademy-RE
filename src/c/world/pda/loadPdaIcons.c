#include "global.h"
#include "structs/PdaScreen.h"

extern u32 ui_pda_dp_digits;
extern u32 ui_pda_dp_digits_pal_normal;
extern u32 ui_pda_hex_tiles;
extern u32 ui_pda_hex_tiles_pal;
extern u32 ui_pda_hexagon;
extern u32 ui_pda_link_disabled_icon;
extern u32 ui_pda_link_disabled_icon_pal;
extern u32 ui_pda_menu_icons;
extern u32 ui_pda_menu_icons_pal_0;
extern u32 ui_pda_record_labels;
extern u32 ui_pda_record_labels_pal;
extern u32 ui_pda_vs_icons;
extern u32 ui_pda_vs_icons_pal;

void LoadPdaIcons(void) {
    LoadDataInWordChuncks((u32)&PLTT + 384, &ui_pda_dp_digits_pal_normal, 32);
    LoadDataInWordChuncks((u32)&VRAM + 32832, &ui_pda_dp_digits, 224 << 2);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 448, &ui_pda_record_labels_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 27072, &ui_pda_record_labels, 9, 2);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 480, &ui_pda_hex_tiles_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 29056, &ui_pda_hex_tiles, 8, 4);
    LoadTiles2D((u32)&OBJ_VRAM + 29312, &ui_pda_hexagon, 4, 4);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 320, &ui_pda_menu_icons_pal_0, 128);
    LoadTiles2D((u32)&OBJ_VRAM + 26624, &ui_pda_menu_icons, 12, 6);
    if (PdaScreen.on_ds) {
        LoadDataInWordChuncks((u32)&OBJ_PLTT + 288, &ui_pda_link_disabled_icon_pal, 32);
        LoadTiles2D((u32)&OBJ_VRAM + 29440, &ui_pda_link_disabled_icon, 4, 4);
    } else {
        LoadDataInWordChuncks((u32)&OBJ_PLTT + 288, &ui_pda_vs_icons_pal, 32);
        LoadTiles2D((u32)&OBJ_VRAM + 29440, &ui_pda_vs_icons, 6, 3);
    }
}
