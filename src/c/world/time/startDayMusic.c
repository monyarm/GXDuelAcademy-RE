#include "global.h"
#include "game/calendar.h"
#include "audio_ids.h"
#include "flags.h"
#include "game/screen.h"
#include "rooms.h"
#include "structs/SaveData.h"

void RunShopVisit(void);
u16 GetFlag(Flag16 flag);
void PlayMusic(enum Music song);

/* where it is not playing yet */
s32 StartDayMusic(void) {
    enum Music song;

    if (WEEKDAY(SaveData.today) == SATURDAY || WEEKDAY(SaveData.today) == SUNDAY) song = MUSIC_WEEKEND;
    else song = MUSIC_WEEKDAY;
    if (NextScreen == RunShopVisit || SaveData.room == ROOM_DUEL_ACADEMY_DUEL_ACADEMY ||
        GetFlag(FLAG_DAY_OVER) == 1)
        PlayMusic(song);
    return 1;
}
