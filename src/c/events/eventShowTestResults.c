#include "global.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void ClearScreenFade(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void LeaveRoomForScreen(u32);
u16 LoadStudentRanking(void);
s32 FadeInStudentRanking(void);
s32 RunStudentRanking(void);
s32 FadeOutTestResults(void);
s32 ClearTestResultsDisplay(void);
s32 ReturnToRoom(u32, u32);
void FadeScreenToBlack(void);

s32 EventShowTestResults(void) {
    s32 done = 0;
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
            LeaveRoomForScreen(1);
            RoomState.step++;
            break;
        case 1:
            if (LoadStudentRanking() != 1) break;
            RoomState.step++;
            break;
        case 2:
            if (FadeInStudentRanking() != 1) break;
            RoomState.step++;
            break;
        case 3:
            if (RunStudentRanking() != 1) break;
            RoomState.step++;
            break;
        case 4:
            if (FadeOutTestResults() != 1) break;
            RoomState.step++;
            break;
        case 5:
            if (ClearTestResultsDisplay() != 1) break;
            RoomState.step++;
            break;
        case 6:
            if (ReturnToRoom(0, 1) != 1) break;
            FadeScreenToBlack();
            RoomState.step++;
            break;
        case 7:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 1) break;
            done = 0;
            RoomState.step++;
            break;
        case 8:
            done = 1;
            break;
    }
    return done;
}
