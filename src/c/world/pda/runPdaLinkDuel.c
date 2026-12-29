#include "global.h"
#include "audio_ids.h"
#include "game/calendar.h"
#include "game/pda.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 DrawPdaLinkEntries(void);
s32 StartDuel(enum DuelKind kind, u32 duel);
void LoadPdaScreen(void);
void PlayMusic(enum Music music);
s32 ShowPdaLinkText(void);
s32 FadeInPda(void);

/* 1 when the page is back */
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
                u32 day = WEEKDAY(SaveData.today);

                if (day == 6 || day == 0) PlayMusic(MUSIC_WEEKEND);
                else PlayMusic(MUSIC_WEEKDAY);
            }
            PdaScreen.link_duel_step = 5;
            break;
        case 5:
            if (ShowPdaLinkText()) PdaScreen.link_duel_step = 7;
            break;
        case 7:
            if (FadeInPda()) {
                PdaScreen.link_duel_step = 0;
                PDA_SLIDE_IN(15);
                return 1;
            }
            break;
    }
    return 0;
}
