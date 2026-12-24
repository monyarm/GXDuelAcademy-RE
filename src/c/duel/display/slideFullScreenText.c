#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
void DrawFullScreenText(u16 x, u16 leaving);

/* in, waits for A, and out */
s32 SlideFullScreenText(void) {
    switch (DuelFieldState.unk_A) {
        case 0:
            DrawFullScreenText(DuelFieldState.unk_1E, 0);
            DuelFieldState.unk_1E += 8;
            if (DuelFieldState.unk_1E > 239) DuelFieldState.unk_A++;
            return 0;
        case 1:
            DrawFullScreenText(240, 0);
            if (SysState.keys_pressed & KEY_A) {
                DuelFieldState.unk_1E = 0;
                DuelFieldState.unk_A++;
            }
            return 0;
        case 2:
            DrawFullScreenText(DuelFieldState.unk_1E, 1);
            DuelFieldState.unk_1E += 8;
            if (DuelFieldState.unk_1E > 239) DuelFieldState.unk_A++;
            return 0;
    }
    DuelFieldState.flags &= 0xFBFD;
    return 1;
}
