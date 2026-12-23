#include "global.h"
#include "structs/PdaScreen.h"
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
    switch (PdaScreen.unk_10_4) {
        case 0:
            if (DrawPdaLinkEntries()) PdaScreen.unk_10_4 = 1;
            break;
        case 1:
            if (StartDuel(1, 0)) PdaScreen.unk_10_4 = 3;
            else PdaScreen.unk_10_4 = 4;
            break;
        case 3:
            if (SysState.run_duel()) PdaScreen.unk_10_4 = 4;
            break;
        case 4:
            LoadPdaScreen();
            {
                u32 day = SaveData.week_day % 7;

                if (day == 6 || day == 0) PlayMusic(0);
                else PlayMusic(1);
            }
            PdaScreen.unk_10_4 = 5;
            break;
        case 5:
            if (F_080C672C()) PdaScreen.unk_10_4 = 7;
            break;
        case 7:
            if (F_080C51C4()) {
                PdaScreen.unk_10_4 = 0;
                PdaScreen.unk_0_13 = 0;
                PdaScreen.unk_0_15 = 15;
                PdaScreen.unk_4 = 0;
                return 1;
            }
            break;
    }
    return 0;
}
