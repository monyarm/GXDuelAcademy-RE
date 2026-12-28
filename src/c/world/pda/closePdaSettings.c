#include "global.h"
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void DrawPdaPageHeader(void);

/* one step per call; 1 once the PDA is back */
s32 ClosePdaSettings(u16 *step) {
    switch (*step) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory(BG_MAP(2), 2048);
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            LoadPdaIcons();
            (*step)++;
            break;
        case 1:
            ShowPdaScreen();
            (*step)++;
            break;
        case 2:
            REG_DISPCNT |= DISPCNT_BG1;
            DrawPdaPageHeader();
            *step = 0;
            return 1;
    }
    return 0;
}
