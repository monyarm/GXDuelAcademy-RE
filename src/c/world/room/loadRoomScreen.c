#include "global.h"
#include "flags.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void LoadRoomBackground(u32 room, u32 period);
void F_0809C9A8(s32 set);
void F_0809C9FC(u32 size, u32 a1);
void DrawLocationBanner(void);
void DrawClockWeekday(void);
void DrawPeriodIcon(void);
u16 GetFlag(u32 flag);
void ClearFlag(u32 flag);
u16 ChooseMail(struct NewMail *out);

/* loads the room's window and banner, then goes to the step that follows an event */
u32 LoadRoomScreen(void) {
    u32 step;

    LoadRoomBackground(SaveData.room, SaveData.period);
    RoomState.unk_154_3 = 0;
    F_0809C9A8(0);
    if (RoomDialog.open) F_0809C9FC(0x9001E, 0);
    DrawLocationBanner();
    DrawClockWeekday();
    DrawPeriodIcon();
    RoomState.wait_frames = 30;
    switch (SysState.unk_222_1) {
        case 2:
            SysState.step_1 = 13;
        case 3:
            SysState.step_1 = 14;
    }
    if (GetFlag(FLAG_MAP_EVENT_PENDING) == 1) {
        ClearFlag(FLAG_MAP_EVENT_PENDING);
        SysState.step_1 = 14;
    }
    RoomState.unk_144 = 0xFFFF;
    if (SaveData.today > 7 && (step = SysState.step_1) == 1)
        RoomState.mail_event = ChooseMail(&RoomState.new_mail);
    else RoomState.mail_event = 0;
    SysState.unk_222_1 = 1;
    return 1;
}
