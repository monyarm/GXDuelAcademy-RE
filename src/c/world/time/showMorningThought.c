#include "global.h"
#include "game/calendar.h"
#include "structs/TextState.h"
#include "audio_ids.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

u16 EventSay(const u16 *);
void PlayMusic(enum Music);
void DarkenMessageArea(void);
void ResetRoomWindows2(void);

/* what the player thinks after getting up: text 53 on the weekend, 59 on the first day, else 54; 1 once it is read */
s32 ShowMorningThought(void) {
    u16 args[2];
    u32 day;

    if (!RoomState.step_started) {
        day = WEEKDAY(SaveData.today);
        if (day == 6 || day == 0) PlayMusic(MUSIC_WEEKEND);
        else PlayMusic(MUSIC_WEEKDAY);
        DarkenMessageArea();
        RoomState.step_started = 1;
    }
    day = WEEKDAY(SaveData.today);
    if (day == 0 || day == 6) args[0] = 53;
    else if (SaveData.today > 1) args[0] = 54;
    else args[0] = 59;
    args[1] = 0;
    if (EventSay(args) == 1) {
        ResetRoomWindows2();
        return 1;
    }
    return 0;
}
