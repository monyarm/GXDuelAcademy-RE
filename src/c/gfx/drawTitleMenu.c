#include "global.h"
#include "structs/ScreenWork.h"

void F_080E841C(u32 position, u32 chosen);
void F_080E843C(u32 position, u32 chosen);

/* draws the title menu: one entry in the middle without a saved game, else two */
void DrawTitleMenu(void) {
    if (TITLE_SCREEN->has_save == 1) {
        switch (TITLE_SCREEN->choice) {
            case 0:
                F_080E841C(32 | 120 << 16, 1);
                F_080E843C(152 | 120 << 16, 0);
                break;
            case 1:
                F_080E841C(32 | 120 << 16, 0);
                F_080E843C(152 | 120 << 16, 1);
                break;
        }
    } else F_080E841C(92 | 120 << 16, 1);
}
