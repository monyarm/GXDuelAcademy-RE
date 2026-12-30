#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

void DrawPrice(u32 points);
void DrawPasswordInput(void);
void DrawPasswordArrows(void);
void AddPasswordScreenSprite(u32);
void DrawEnteredPassword(u32);
void DrawPasswordBox(u32, u32);
void DrawPasswordArrow(void);
void DrawPasswordError(void);

void DrawPasswordScreen(void) {
    if (PASSWORD_SCREEN->points_shown) DrawPrice(SaveData.duel_points);
    switch (PASSWORD_SCREEN->step) {
        case PASSWORD_ENTER:
            DrawPasswordInput();
            DrawPasswordArrows();
            break;
        case PASSWORD_ALL_DIGITS:
            DrawPasswordInput();
            DrawPasswordArrows();
            AddPasswordScreenSprite(4);
            return;
        case PASSWORD_CHECK:
            DrawEnteredPassword(7);
            break;
        case PASSWORD_ASK_TO_BUY:
            DrawPasswordBox(0, 0);
        case PASSWORD_ACCEPTED:
            DrawEnteredPassword(6);
            DrawPasswordArrow();
            break;
        case PASSWORD_REFUSED:
            DrawPasswordError();
            break;
    }
    AddPasswordScreenSprite(3);
}
