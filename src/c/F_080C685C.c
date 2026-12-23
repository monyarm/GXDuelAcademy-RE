#include "global.h"
#include "game/bg.h"
#include "structs/PdaScreen.h"

void F_080C46A4(void);
void ShowPdaScreen(void);
void F_080C4BDC(void);

s32 F_080C685C(void) {
    switch (PdaScreen.unk_12) {
        case 0:
            FastClearMemory(&OAM, sizeof(OAM));
            F_080C46A4();
            PdaScreen.unk_12++;
            break;
        case 1:
            ShowPdaScreen();
            PdaScreen.unk_12++;
            break;
        case 2:
            F_080C4BDC();
            PdaScreen.unk_12 = 0;
            return 1;
    }
    return 0;
}
