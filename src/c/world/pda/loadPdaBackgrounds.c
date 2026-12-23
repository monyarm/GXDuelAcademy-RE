#include "global.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_1[], scene_pda_ui_2[], scene_pda_ui_3[];
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);

/* loads the three backgrounds of the PDA */
void LoadPdaBackgrounds(void) {
    CardPileBackgroundLoad((u8 *)&VRAM + 0x800, 2, 0, 13, 0x120, scene_pda_ui_2);
    CardPileBackgroundLoad((u8 *)&VRAM + 0x800, 2, 15, 14, 0x90, scene_pda_ui_3);
    CardPileBackgroundLoad((u8 *)&VRAM + 0x1800, 0, 0, 15, 8, scene_pda_ui_1);
}
