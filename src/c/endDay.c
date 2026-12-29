#include "global.h"
#include "game/calendar.h"
#include "flags.h"
#include "rooms.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
void ClearDialogueFunction(s32 index);
void HideRoomLayers(void);
void CloseMessageWindow(void);
void RestockPacks(void);
u16 AdvanceTime(void);
void ClearFlag(enum Flag flag);
s32 RunDay(void);
void StartScreen(ScreenFunc screen);

/* clears what lasts one day, counts the days to the next weekend on Mondays, starts the next */
s32 EndDay(void) {
    u32 i;

    REG_DISPCNT = 0;
    for (i = 0; i < 3; i++) ClearDialogueFunction(i);
    HideRoomLayers();
    CloseMessageWindow();
    CloseSprites();
    SysState.vblank_callback = NULL;
    if (WEEKDAY(SaveData.today) == MONDAY) {
        RestockPacks();
        SysState.days_passed = AdvanceTime();
    }
    ClearFlag(FLAG_DAY_OVER);
    ClearFlag(FLAG_HOME_FOR_THE_NIGHT);
    ClearFlag(FLAG_WEEK_PLANNED);
    for (i = 0; i < ROOM_COUNT; i++) SaveData.rooms[i].closed = 0;
    SysState.room_visited = 0;
    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
    StartScreen(RunDay);
    return 0;
}
