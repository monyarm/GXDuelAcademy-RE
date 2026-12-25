#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
void DrawFullScreenText(u16 x, u16 leaving);

/* in, waits for A, and out */
s32 SlideFullScreenText(void) {
    switch (DuelFieldState.scratch) {
        case 0:
            DrawFullScreenText(DuelFieldState.text_width, 0);
            DuelFieldState.text_width += 8;
            if (DuelFieldState.text_width > 239) DuelFieldState.scratch++;
            return 0;
        case 1:
            DrawFullScreenText(240, 0);
            if (SysState.keys_pressed & KEY_A) {
                DuelFieldState.text_width = 0;
                DuelFieldState.scratch++;
            }
            return 0;
        case 2:
            DrawFullScreenText(DuelFieldState.text_width, 1);
            DuelFieldState.text_width += 8;
            if (DuelFieldState.text_width > 239) DuelFieldState.scratch++;
            return 0;
    }
    DuelFieldState.flags &= ~(FIELD_TEXT_SLIDING | FIELD_INFO_LOADED);
    return 1;
}
