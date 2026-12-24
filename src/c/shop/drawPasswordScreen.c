#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

void DrawPrice(u32 points);
void DrawPasswordInput(void);
void DrawPasswordArrows(void);
void F_080D6C5C(u32);
void DrawEnteredPassword(u32);
void DrawPasswordBox(u32, u32);
void F_080D6C84(void);
void F_080D6BA8(void);

void DrawPasswordScreen(void) {
    if (PASSWORD_SCREEN->unk_10_7) DrawPrice(SaveData.duel_points);
    switch (PASSWORD_SCREEN->step) {
        case 0:
            DrawPasswordInput();
            DrawPasswordArrows();
            break;
        case 1:
            DrawPasswordInput();
            DrawPasswordArrows();
            F_080D6C5C(4);
            return;
        case 2:
            DrawEnteredPassword(7);
            break;
        case 4:
            DrawPasswordBox(0, 0);
        case 3:
            DrawEnteredPassword(6);
            F_080D6C84();
            break;
        case 5:
            F_080D6BA8();
            break;
    }
    F_080D6C5C(3);
}
