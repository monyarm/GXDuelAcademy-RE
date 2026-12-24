#include "global.h"

extern u32 ui_card_info_frame_small;
extern u32 ui_card_info_lr_buttons_pal;
extern u32 ui_deck_blue_bar;
extern u32 ui_deck_count_digits_pal;
extern u32 ui_deck_info_frame;
extern u32 ui_deck_meter_bar;
extern u32 ui_deck_slots;
extern u32 ui_deck_status_icons;
extern u32 ui_deck_status_icons_pal;
extern u32 ui_system_debug_font_pal;

void LoadDeckInfoSprites(void) {
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 32, &ui_card_info_lr_buttons_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 27648, &ui_deck_slots, 12, 5);
    LoadTiles2D((u32)&OBJ_VRAM + 21888, &ui_deck_meter_bar, 10, 1);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 128, &ui_deck_count_digits_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 1024, &ui_deck_info_frame, 19, 4);
    LoadTiles2D((u32)&OBJ_VRAM + 23296, &ui_deck_blue_bar, 5, 2);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 96, &ui_deck_status_icons_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 22912, &ui_deck_status_icons, 12, 2);
    LoadTiles2D((u32)&OBJ_VRAM + 25344, &ui_card_info_frame_small, 8, 8);
    LoadDataInWordChuncks(&OBJ_PLTT, &ui_system_debug_font_pal, 32);
    *(u16 *)&OBJ_PLTT = 0;
    return;
}
