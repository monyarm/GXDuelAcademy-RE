#include "global.h"

extern u32 ui_password_swirl;
extern u32 ui_password_swirl_pal;
extern u32 ui_password_ui_password_digits;
extern u32 ui_password_ui_password_digits_pal_empty_slot;
extern u32 ui_password_ui_password_digits_pal_entered;
extern u32 ui_password_ui_password_digits_pal_glow_0;
extern u32 ui_password_ui_password_digits_pal_main;
extern u32 ui_ui_elements;

void LoadPasswordGraphics(void) {
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 96, &ui_password_ui_password_digits_pal_glow_0, 32);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 128, &ui_password_ui_password_digits_pal_glow_0, 32);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 160, &ui_password_ui_password_digits_pal_empty_slot, 32);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 192, &ui_password_ui_password_digits_pal_entered, 32);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 224, &ui_password_ui_password_digits_pal_entered, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 4096, &ui_password_ui_password_digits, 24, 4);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 32, &ui_password_ui_password_digits_pal_main, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 512, &ui_ui_elements, 16, 4);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 256, &ui_password_swirl_pal, 32);
    LoadTiles2D((u32)&OBJ_VRAM + 4864, &ui_password_swirl, 8, 3);
    LoadTiles2D((u32)&OBJ_VRAM + 2048, (u32)&ui_password_swirl + (192 << 2), 8, 1);
}
