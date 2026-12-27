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
        case 0:
            DrawPasswordInput();
            DrawPasswordArrows();
            break;
        case 1:
            DrawPasswordInput();
            DrawPasswordArrows();
            AddPasswordScreenSprite(4);
            return;
        case 2:
            DrawEnteredPassword(7);
            break;
        case 4:
            DrawPasswordBox(0, 0);
        case 3:
            DrawEnteredPassword(6);
            DrawPasswordArrow();
            break;
        case 5:
            DrawPasswordError();
            break;
    }
    AddPasswordScreenSprite(3);
}
