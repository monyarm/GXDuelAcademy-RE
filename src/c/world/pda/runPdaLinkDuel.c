#include "global.h"
#include "game/pda.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 DrawPdaLinkEntries(void);
s32 StartDuel(u32 kind, u32 duel);
void LoadPdaScreen(void);
void PlayMusic(u32 music);
s32 F_080C672C(void);
s32 F_080C51C4(void);

/* a link duel, started from the PDA's link page; returns 1 when the page is back */
s32 RunPdaLinkDuel(void) {
    switch (PdaScreen.link_duel_step) {
        case 0:
            if (DrawPdaLinkEntries()) PdaScreen.link_duel_step = 1;
            break;
        case 1:
            if (StartDuel(1, 0)) PdaScreen.link_duel_step = 3;
            else PdaScreen.link_duel_step = 4;
            break;
        case 3:
            if (SysState.run_duel()) PdaScreen.link_duel_step = 4;
            break;
        case 4:
            LoadPdaScreen();
            {
                u32 day = SaveData.week_day % 7;

                if (day == 6 || day == 0) PlayMusic(0);
                else PlayMusic(1);
            }
            PdaScreen.link_duel_step = 5;
            break;
        case 5:
            if (F_080C672C()) PdaScreen.link_duel_step = 7;
            break;
        case 7:
            if (F_080C51C4()) {
                PdaScreen.link_duel_step = 0;
                PDA_SLIDE_IN(15);
                return 1;
            }
            break;
    }
    return 0;
}
