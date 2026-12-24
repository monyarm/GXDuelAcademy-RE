#include "global.h"
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void F_080C4BDC(void);

/* goes back to the PDA's screen in three steps; 1 once it is shown */
s32 F_080C44D0(u16 *step) {
    switch (*step) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory((u8 *)&VRAM + 0x1000, 2048);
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
            F_080C4BDC();
            *step = 0;
            return 1;
    }
    return 0;
}
