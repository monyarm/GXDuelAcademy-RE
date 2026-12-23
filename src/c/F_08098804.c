#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
void F_08098784(u16 x, u16 leaving);

/* slides the text in, waits for A, and slides it out */
s32 F_08098804(void) {
    switch (DuelFieldState.unk_A) {
        case 0:
            F_08098784(DuelFieldState.unk_1E, 0);
            DuelFieldState.unk_1E += 8;
            if (DuelFieldState.unk_1E > 239) DuelFieldState.unk_A++;
            return 0;
        case 1:
            F_08098784(240, 0);
            if (SysState.keys_pressed & KEY_A) {
                DuelFieldState.unk_1E = 0;
                DuelFieldState.unk_A++;
            }
            return 0;
        case 2:
            F_08098784(DuelFieldState.unk_1E, 1);
            DuelFieldState.unk_1E += 8;
            if (DuelFieldState.unk_1E > 239) DuelFieldState.unk_A++;
            return 0;
    }
    DuelFieldState.flags &= 0xFBFD;
    return 1;
}
