#include "global.h"
#include "game/scene.h"
#include "structs/TextState.h"
#include "structs/PdaScreen.h"
void LoadDebugFont(void);
void LoadPdaIcons(void);
void ShowPdaScreen(void);
void DrawPdaPageHeader(void);
extern const u8 scene_pda_ui_2[];

s32 ClosePdaDuelists(void) {
    switch (PdaScreen.substep) {
        case 0:
            LoadDebugFont();
            ((u16 *)&PLTT)[8] = 0;
            LoadSceneToBg(BG_MAP(1), 2, 0, 13, 0x120, scene_pda_ui_2);
            REG_DISPCNT &= ~DISPCNT_BG3;
            PdaScreen.substep++;
            break;
        case 1:
            LoadPdaIcons();
            PdaScreen.substep++;
            break;
        case 2:
            ShowPdaScreen();
            PdaScreen.substep++;
            break;
        case 3:
            DrawPdaPageHeader();
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
