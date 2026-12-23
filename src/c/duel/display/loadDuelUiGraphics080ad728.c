#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u8 ui_deck_slots_pal_slifer[][32]; /* one per dorm */
extern const u8 ui_deck_count_digits[], ui_deck_count_digits_pal[];
extern const u8 ui_deck_slots[], ui_deck_meter_bar[], ui_deck_info_frame[], ui_deck_blue_bar[];
extern const u8 ui_card_info_frame_small[];
extern const u8 ui_ui_elements_pal[], ui_system_debug_font_pal[], ui_deck_sort_icons_pal[];

void LoadDuelUiGraphics080ad728(void) {
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x5980, ui_deck_count_digits, 10, 2);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x20, ui_deck_slots_pal_slifer[CardListScreen.unk_1903_0], 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6C00, ui_deck_slots, 12, 5);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x5580, ui_deck_meter_bar, 10, 1);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x80, ui_deck_count_digits_pal, 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x400, ui_deck_info_frame, 19, 4);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x5B00, ui_deck_blue_bar, 5, 2);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x60, ui_ui_elements_pal, 32);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x6300, ui_card_info_frame_small, 8, 8);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_system_debug_font_pal, 32);
    *(u16 *)&OBJ_PLTT = 0;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x40, ui_deck_sort_icons_pal, 32);
}
