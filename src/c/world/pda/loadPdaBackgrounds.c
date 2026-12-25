#include "global.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_1[], scene_pda_ui_2[], scene_pda_ui_3[];
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);

void LoadPdaBackgrounds(void) {
    CardPileBackgroundLoad(BG_MAP(1), 2, 0, 13, 0x120, scene_pda_ui_2);
    CardPileBackgroundLoad(BG_MAP(1), 2, 15, 14, 0x90, scene_pda_ui_3);
    CardPileBackgroundLoad(BG_MAP(3), 0, 0, 15, 8, scene_pda_ui_1);
}
