#include "global.h"
#include "game/pda.h"

s32 OpenDeckEditor(s32);
s32 RunDeckEditorSteps(void);
u32 CloseCardList(void);
void LoadPdaScreen(void);
s32 FadeInPda(void);

void RunPdaDeckList(void) {
    switch (PdaScreen.page_step) {
        case 0:
            if (DrawPdaMenu()) PdaScreen.page_step = 1;
            break;
        case 1:
            if (OpenDeckEditor(0)) PdaScreen.page_step = 3;
            break;
        case 3:
            if (RunDeckEditorSteps()) PdaScreen.page_step = 5;
            break;
        case 5:
            if (CloseCardList()) {
                LoadPdaScreen();
                PdaScreen.page_step = 7;
            }
            break;
        case 7:
            if (FadeInPda()) {
                CLOSE_PDA_PAGE();
            }
            break;
    }
}
