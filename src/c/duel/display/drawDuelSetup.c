#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/DuelState.h"

void DrawTurnOrderChoice(void);
void DrawCoinCall(void);
void F_0809B488(void);
void F_0809B590(void);
void F_0809B6B4(void);
void F_0809B800(void);
void F_0809ADCC(void);
void F_0809AFB0(void);
void F_0809B1E4(void);
void F_0809B910(void);

void DrawDuelSetup(void) {
    switch (DuelState.setup_prompt) {
        case 2:
            if (DuelSettings.step != 3) DrawTurnOrderChoice();
            break;
        case 3:
        case 4:
            DrawCoinCall();
            break;
        case 8:
            if (DuelSettings.step != 3) F_0809B488();
            break;
        case 9:
            F_0809B590();
            break;
        case 10:
            F_0809B6B4();
            break;
        case 11:
            F_0809B800();
            break;
        case 5:
            F_0809ADCC();
            break;
        case 6:
            F_0809AFB0();
            break;
        case 7:
            F_0809B1E4();
            break;
        case 1:
        case 12:
            F_0809B910();
            break;
    }
}
