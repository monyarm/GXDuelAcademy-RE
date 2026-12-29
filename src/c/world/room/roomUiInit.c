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
void InitRoomLayers(void);

/* clears the room screen's state and starts its script, SysState.event */
s32 RoomUiInit(void) {
    CallsFastClearMemory(&RoomState, sizeof(RoomState));
    SysState.gfx_flags = GFX_SPRITES;
    REG_DISPCNT = 0;
    ResetBgAffine();
    BgResetOffsets();
    REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDY = 0;
    REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
    REG_WINOUT = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE(0, 160);
    REG_DISPCNT &= ~DISPCNT_WIN0;
    FadeScreenToBlack();
    SetUpRoomBackgrounds();
    ClearRoomBackdrop();
    ClearRoomNpcs();
    InitRoomLayers();
    RoomState.next_screen = NULL;
    RoomState.frame_callback = 0;
    RoomState.scroll_x = 0;
    RoomState.scroll_y = 0;
    RoomState.step = 0;
    RoomState.script = GetEventScript(SysState.event);
    RoomState.step_started = 0;
    RoomState.command_started = 0;
    RoomState.script_jumped = 0;
    RoomState.background_off = 0;
    RoomState.npcs_off = 0;
    RoomState.called_before = 0;
    RoomState.work_cleared = 0;
    CallsFastClearMemory(&EventWork, sizeof(EventWork));
    RoomState.previous_song = 0xFFFF;
    return 1;
}
