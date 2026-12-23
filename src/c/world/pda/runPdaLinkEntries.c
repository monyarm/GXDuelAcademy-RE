#include "global.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

s32 RunPdaLinkDuel(void);
s32 F_080C62C8(void);
void F_080C50C8(void);
s32 DrawPdaLinkEntries(void);
void F_080C6530(void);
void PlaySfx(u32 sound);

/* the PDA's link page: a link duel or a trade; returns 1 to leave it */
s32 RunPdaLinkEntries(void) {
    if (PdaScreen.unk_0_12) {
        switch (PdaScreen.unk_0_10) {
            case 1:
                if (RunPdaLinkDuel()) PdaScreen.unk_0_12 = 0;
                break;
            case 0:
                if (F_080C62C8()) PdaScreen.unk_0_12 = 0;
                break;
            default:
                PdaScreen.unk_0_12 = 0;
                break;
        }
    } else {
        F_080C50C8();
        DrawPdaLinkEntries();
        if (SysState.keys_pressed & KEY_LEFT) {
            if (PdaScreen.unk_0_10) {
                PdaScreen.unk_0_10 = 0;
                F_080C6530();
                PlaySfx(0);
            }
        }
        if (SysState.keys_pressed & KEY_RIGHT) {
            if (!PdaScreen.unk_0_10) {
                PdaScreen.unk_0_10 = 1;
                F_080C6530();
                PlaySfx(0);
            }
        }
        if (SysState.keys_pressed & KEY_A) {
            PdaScreen.unk_0_12 = 1;
            PdaScreen.unk_0_13 = 2;
            PdaScreen.unk_0_15 = 0;
            PdaScreen.unk_4 = 0;
            PlaySfx(1);
        } else if (SysState.keys_pressed & KEY_B) {
            PlaySfx(2);
            return 1;
        }
    }
    return 0;
}
