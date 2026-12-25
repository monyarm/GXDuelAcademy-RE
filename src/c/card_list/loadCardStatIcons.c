#include "global.h"

extern u32 ui_deck_card_type_frames;
extern u32 ui_deck_card_type_frames_pal;
extern u32 ui_deck_stat_glyphs;
extern u32 ui_deck_stat_glyphs_pal;

void LoadCardStatIcons(void) {
    LoadDataInWordChuncks((u32)&PLTT + 288, &ui_deck_stat_glyphs_pal, 32);
    LoadDataInWordChuncks((u32)&VRAM + 37696, &ui_deck_stat_glyphs, 160 << 2);
    LoadDataInWordChuncks((u32)&PLTT + 320, &ui_deck_card_type_frames_pal, 32);
    LoadDataInWordChuncks((u32)&VRAM + 36544, &ui_deck_card_type_frames, 192 << 2);
}
