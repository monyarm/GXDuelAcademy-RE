#include "global.h"

extern u32 ui_card_info_digits;
extern u32 ui_card_info_frame;
extern u32 ui_card_info_frame_pal;
extern u32 ui_card_info_lr_buttons;
extern u32 ui_card_info_lr_buttons_pal;

void LoadCardInfoSprites(void) {
    LoadTiles2D((u32)&OBJ_VRAM + 1024, &ui_card_info_frame, 19, 4);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 128, &ui_card_info_frame_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 20864, &ui_card_info_digits, 11, 1);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 32, &ui_card_info_lr_buttons_pal, 32);
#ifdef REGION_JP
    LoadTiles2D((u32)&OBJ_VRAM + 21248, &ui_card_info_lr_buttons, 2, 2);
#else
    LoadTiles2D((u32)&OBJ_VRAM + 21248, &ui_card_info_lr_buttons, 6, 2);
#endif
}
