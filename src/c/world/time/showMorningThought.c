#include "global.h"
#include "structs/TextState.h"
#include "audio_ids.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

u16 EventSay(const u16 *);
void PlayMusic(u32);
void F_0809E2D8(void);
void F_0809E334(void);

/* what the player thinks after getting up: text 53 on the weekend, 59 on the first day, else 54; 1 once it is read */
s32 ShowMorningThought(void) {
    u16 args[2];
    u32 day;

    if (!RoomState.unk_154_0) {
        day = SaveData.week_day % 7;
        if (day == 6 || day == 0) PlayMusic(MUSIC_WEEKEND);
        else PlayMusic(MUSIC_WEEKDAY);
        F_0809E2D8();
        RoomState.unk_154_0 = 1;
    }
    day = SaveData.week_day % 7;
    if (day == 0 || day == 6) args[0] = 53;
    else if (SaveData.week_day > 1) args[0] = 54;
    else args[0] = 59;
    args[1] = 0;
    if (EventSay(args) == 1) {
        F_0809E334();
        return 1;
    }
    return 0;
}
