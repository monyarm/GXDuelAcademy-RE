#include "global.h"
#include "audio_ids.h"
#include "game/bg.h"
#include "game/calendar.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void LoadPdaScreen(void);
void PlayMusic(enum Music song);

s32 InitPda(void) {
    FastClearMemory(&PdaScreen, 36);
    PdaScreen.dorm = SaveData.player.dorm;
    PdaScreen.on_ds = SysState.on_ds;
    PdaScreen.entry = PDA_EDIT_DECK;
    LoadPdaScreen();
    if (SysState.resume_day_music) {
        enum Weekday weekday = WEEKDAY(SaveData.today);

        if (weekday == SATURDAY || weekday == SUNDAY) PlayMusic(MUSIC_WEEKEND);
        else PlayMusic(MUSIC_WEEKDAY);
        SysState.resume_day_music = 0;
    }
    return 1;
}
