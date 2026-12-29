#include "global.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void ClearScreenFade(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void LeaveRoomForScreen(u32);
u16 OpenNameEntry(void);
void AllowNameEntryCancel(void);
void SetEnteredName(u8 *name);
u16 FadeInNameEntry(void);
u16 UpdateNameEntry(void);
u16 FadeOutNameEntry(void);
u16 CloseNameEntry(void);
s32 CopyEnteredName(u8 *name);
void ClearRoomNpcs(void);
void InitRoomLayers(void);
s32 ReturnToRoom(u32, u32);
void FadeScreenToBlack(void);

/* lets the player enter their name; goes to the script args[0] if they do not */
s32 EventNameEntry(const u16 *args) {
    s32 done = 0;
    u32 script = args[0];
    u32 i;

    if (!RoomState.command_started) {
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.wait_frames = 0;
        ClearScreenFade();
        RoomState.step = 0;
        RoomState.command_started = 1;
    }
    switch (RoomState.step) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 1) break;
            LeaveRoomForScreen(0);
            RoomState.step++;
            break;
        case 1:
            if (OpenNameEntry() != 1) break;
            AllowNameEntryCancel();
            SetEnteredName((u8 *)SaveData.player.name);
            RoomState.step++;
            break;
        case 2:
            if (FadeInNameEntry() != 1) break;
            RoomState.step++;
            break;
        case 3:
            if (UpdateNameEntry() != 1) break;
            RoomState.step++;
            break;
        case 4:
            if (FadeOutNameEntry() != 1) break;
            RoomState.step++;
            break;
        case 5:
            if (CloseNameEntry() != 1) break;
            if (CopyEnteredName((u8 *)SaveData.player.name) == 1) RoomState.name_entered = 1;
            else RoomState.name_entered = 0;
            ClearRoomNpcs();
            InitRoomLayers();
            RoomState.step++;
            break;
        case 6:
            if (ReturnToRoom(RoomState.name_entered ? 0 : script, 0) != 1) break;
            FadeScreenToBlack();
            RoomState.step++;
            break;
        case 7:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 1) break;
            done = 0;
            RoomState.step++;
            break;
        case 8:
            if (!RoomState.name_entered) {
                RoomState.script = GetEventScript(script);
                RoomState.script_jumped = 1;
            }
            done = 1;
            break;
    }
    return done;
}
