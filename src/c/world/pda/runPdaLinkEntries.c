#include "global.h"
#include "audio_ids.h"
#include "game/pda.h"
#include "structs/SysState.h"

s32 RunPdaLinkDuel(void);
s32 RunPdaCardTrade(void);
void PulsePdaCursor(void);
s32 DrawPdaLinkEntries(void);
void DrawPdaLinkText(void);
void PlaySfx(enum Sound sound);

/* a link duel or a trade; 1 to leave the page */
s32 RunPdaLinkEntries(void) {
    if (PdaScreen.link_entry_running) {
        switch (PdaScreen.link_entry) {
            case 1:
                if (RunPdaLinkDuel()) PdaScreen.link_entry_running = 0;
                break;
            case 0:
                if (RunPdaCardTrade()) PdaScreen.link_entry_running = 0;
                break;
            default:
                PdaScreen.link_entry_running = 0;
                break;
        }
    } else {
        PulsePdaCursor();
        DrawPdaLinkEntries();
        if (SysState.keys_pressed & KEY_LEFT) {
            if (PdaScreen.link_entry) {
                PdaScreen.link_entry = 0;
                DrawPdaLinkText();
                PlaySfx(SOUND_CURSOR);
            }
        }
        if (SysState.keys_pressed & KEY_RIGHT) {
            if (!PdaScreen.link_entry) {
                PdaScreen.link_entry = 1;
                DrawPdaLinkText();
                PlaySfx(SOUND_CURSOR);
            }
        }
        if (SysState.keys_pressed & KEY_A) {
            PdaScreen.link_entry_running = 1;
            PDA_SLIDE_OUT();
            PlaySfx(SOUND_CONFIRM);
        } else if (SysState.keys_pressed & KEY_B) {
            PlaySfx(SOUND_CANCEL);
            return 1;
        }
    }
    return 0;
}
