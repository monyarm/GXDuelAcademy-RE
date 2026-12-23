#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

void F_080D7354(u32 points);
void F_080D6ACC(void);
void DrawPasswordArrows(void);
void F_080D6C5C(u32);
void F_080D6B68(u32);
void DrawPasswordBox(u32, u32);
void F_080D6C84(void);
void F_080D6BA8(void);

/* draws the password machine's step */
void DrawPasswordScreen(void) {
    if (PASSWORD_SCREEN->unk_10_7) F_080D7354(SaveData.duel_points);
    switch (PASSWORD_SCREEN->step) {
        case 0:
            F_080D6ACC();
            DrawPasswordArrows();
            break;
        case 1:
            F_080D6ACC();
            DrawPasswordArrows();
            F_080D6C5C(4);
            return;
        case 2:
            F_080D6B68(7);
            break;
        case 4:
            DrawPasswordBox(0, 0);
        case 3:
            F_080D6B68(6);
            F_080D6C84();
            break;
        case 5:
            F_080D6BA8();
            break;
    }
    F_080D6C5C(3);
}
