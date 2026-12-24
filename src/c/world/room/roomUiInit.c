#include "global.h"
#include "structs/EventWork.h"
#include "game/event.h"
#include "structs/RoomState.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void ResetBgAffine(void);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void SetUpRoomBackgrounds(void);
void ClearRoomBackdrop(void);
void ClearRoomNpcs(void);
void F_0809BF84(void);

/* clears the room screen's state and starts its script, SysState.event */
s32 RoomUiInit(void) {
    CallsFastClearMemory(&RoomState, sizeof(RoomState));
    SysState.unk_174 = 1;
    REG_DISPCNT = 0;
    ResetBgAffine();
    BgResetOffsets();
    REG_BLDCNT = 0x3F3F;
    REG_BLDY = 0;
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3F;
    REG_WIN0H = 240;
    REG_WIN0V = 160;
    REG_DISPCNT &= ~DISPCNT_WIN0;
    FadeScreenToBlack();
    SetUpRoomBackgrounds();
    ClearRoomBackdrop();
    ClearRoomNpcs();
    F_0809BF84();
    RoomState.next_screen = NULL;
    RoomState.unk_150 = 0;
    RoomState.scroll_x = 0;
    RoomState.scroll_y = 0;
    RoomState.step = 0;
    RoomState.script = GetEventScript(SysState.event);
    RoomState.unk_154_0 = 0;
    RoomState.command_started = 0;
    RoomState.script_jumped = 0;
    RoomState.unk_154_4 = 0;
    RoomState.unk_154_5 = 0;
    RoomState.unk_154_6 = 0;
    RoomState.unk_154_7 = 0;
    CallsFastClearMemory(&EventWork, sizeof(EventWork));
    RoomState.previous_song = 0xFFFF;
    return 1;
}
