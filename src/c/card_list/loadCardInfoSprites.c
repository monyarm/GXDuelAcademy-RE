#include "global.h"

extern u32 ui_card_info_digits;
extern u32 ui_card_info_frame;
extern u32 ui_card_info_frame_pal;
extern u32 ui_card_info_lr_buttons;
extern u32 ui_card_info_lr_buttons_pal;

void LoadCardInfoSprites(void) {
    LoadTiles2D(OBJ_TILE_ADDRESS(32), &ui_card_info_frame, 19, 4);
    LoadDataInWordChuncks(OBJ_PALETTE(4), &ui_card_info_frame_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(652), &ui_card_info_digits, 11, 1);
    LoadDataInWordChuncks(OBJ_PALETTE(1), &ui_card_info_lr_buttons_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(664), &ui_card_info_lr_buttons, REGION_JP ? 2 : 6, 2);
}
