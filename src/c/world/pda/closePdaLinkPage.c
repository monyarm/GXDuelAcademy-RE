#include "global.h"
#include "game/bg.h"
#include "structs/PdaScreen.h"

void LoadPdaIcons(void);
void ShowPdaScreen(void);
void DrawPdaPageHeader(void);

s32 ClosePdaLinkPage(void) {
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            LoadPdaIcons();
            PdaScreen.substep++;
            break;
        case 1:
            ShowPdaScreen();
            PdaScreen.substep++;
            break;
        case 2:
            DrawPdaPageHeader();
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
