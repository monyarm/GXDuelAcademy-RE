#include "global.h"
#include "structs/TextState.h"
#include "structs/PdaScreen.h"

extern const u8 scene_pda_ui_2[];
void CardPileBackgroundLoad(void *, u32, u32, u32, u32, const void *);
void LoadDebugFont(void);
void BgResetOffsets(void);
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void DrawPdaPageHeader(void);

/* one step per call; 1 once the page is back */
s32 CloseNewMail(void) {
    switch (PdaScreen.substep) {
        case 0:
            REG_DISPCNT &= ~DISPCNT_BG1;
            CardPileBackgroundLoad(BG_MAP(1), 2, 0, 13, 0x120, scene_pda_ui_2);
            PdaScreen.substep++;
            break;
        case 1:
            LoadDebugFont();
            ((u16 *)&PLTT)[8] = 0;
            PdaScreen.substep++;
            break;
        case 2:
            FastClearMemory(BG_MAP(2), 0x800);
            BgResetOffsets();
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_DISPCNT &= ~DISPCNT_BG3;
            LoadPdaIcons();
            PdaScreen.substep++;
            break;
        case 3:
            ShowPdaScreen();
            PdaScreen.substep++;
            break;
        case 4:
            REG_DISPCNT |= DISPCNT_BG1;
            DrawPdaPageHeader();
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
