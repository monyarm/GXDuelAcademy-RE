#include "global.h"
#include "game/room.h"
#include "flags.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void LoadRoomBackground(u32 room, u32 period);
void DrawLocationBanner(void);
void DrawClockWeekday(void);
void DrawPeriodIcon(void);
u16 GetFlag(enum Flag flag);
void ClearFlag(enum Flag flag);
u16 ChooseMail(struct NewMail *out);

/* loads the room's window and banner, then goes to the step that follows an event */
u32 LoadRoomScreen(void) {
    u32 step;

    LoadRoomBackground(SaveData.room, SaveData.period);
    RoomState.reload_background = 0;
    LoadMessageWindow(0);
    if (RoomDialog.open) DrawMessageWindow(FULL_WINDOW, 0);
    DrawLocationBanner();
    DrawClockWeekday();
    DrawPeriodIcon();
    RoomState.wait_frames = 30;
    switch (SysState.room_visited) {
        case 2:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_START_AGAIN); /* goes on to the other case */
        case 3:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_ADVANCE_TIME);
    }
    if (GetFlag(FLAG_MAP_EVENT_PENDING) == 1) {
        ClearFlag(FLAG_MAP_EVENT_PENDING);
        NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_ADVANCE_TIME);
    }
    RoomState.previous_song = 0xFFFF;
    if (SaveData.today > 7 && (step = SysState.step_1) == NIGHT_ROOM_LOAD_SCREEN)
        RoomState.mail_event = ChooseMail(&RoomState.new_mail);
    else RoomState.mail_event = 0;
    SysState.room_visited = 1;
    return 1;
}
