#include "global.h"

extern u32 OBJ_PLTT;
extern u32 OBJ_VRAM;
extern u32 ui_deck_warning_box;
extern u32 ui_deck_warning_box_pal;

void F_080C14DC(void) {
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 160, &ui_deck_warning_box_pal, 32);
    F_080E3D74((u32)&OBJ_VRAM + 9216, &ui_deck_warning_box, 24, 8);
}
