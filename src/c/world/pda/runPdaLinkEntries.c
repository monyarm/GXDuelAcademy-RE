#include "global.h"
#include "game/pda.h"
#include "structs/SysState.h"

s32 RunPdaLinkDuel(void);
s32 F_080C62C8(void);
void F_080C50C8(void);
s32 DrawPdaLinkEntries(void);
void F_080C6530(void);
void PlaySfx(u32 sound);

/* the PDA's link page: a link duel or a trade; returns 1 to leave it */
s32 RunPdaLinkEntries(void) {
    if (PdaScreen.link_entry_running) {
        switch (PdaScreen.link_entry) {
            case 1:
                if (RunPdaLinkDuel()) PdaScreen.link_entry_running = 0;
                break;
            case 0:
                if (F_080C62C8()) PdaScreen.link_entry_running = 0;
                break;
            default:
                PdaScreen.link_entry_running = 0;
                break;
        }
    } else {
        F_080C50C8();
        DrawPdaLinkEntries();
        if (SysState.keys_pressed & KEY_LEFT) {
            if (PdaScreen.link_entry) {
                PdaScreen.link_entry = 0;
                F_080C6530();
                PlaySfx(0);
            }
        }
        if (SysState.keys_pressed & KEY_RIGHT) {
            if (!PdaScreen.link_entry) {
                PdaScreen.link_entry = 1;
                F_080C6530();
                PlaySfx(0);
            }
        }
        if (SysState.keys_pressed & KEY_A) {
            PdaScreen.link_entry_running = 1;
            PDA_SLIDE_OUT();
            PlaySfx(1);
        } else if (SysState.keys_pressed & KEY_B) {
            PlaySfx(2);
            return 1;
        }
    }
    return 0;
}
