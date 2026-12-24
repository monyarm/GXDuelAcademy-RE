#include "global.h"

extern u32 ui_deck_warning_box;
extern u32 ui_deck_warning_box_pal;

void LoadDeckWarningBox(void) {
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 160, &ui_deck_warning_box_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 9216, &ui_deck_warning_box, 24, 8);
}
