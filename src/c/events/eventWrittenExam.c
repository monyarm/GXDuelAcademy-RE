#include "global.h"
#include "game/event.h"
#include "structs/ExamScreen.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern u8 MessageText[];
void InitExamScreen(struct ExamScreen *screen, void *npcs, void *layer_buffer, u32 examiner);
void ExamVBlank(void);
void ClearScreenFade(void);
s32 FadeOut(s32 speed);
void RoomCleanupForMenu(u32 music);
u16 RunExamSteps(void);
s32 RoomMenuTransitionUpdate(u32, u32);
void FadeScreenToBlack(void);
s32 FadeIn(s32 speed);
const u16 *GetEventScript(u32 event);

/* args: the events to go on with if it is passed and if it is failed */
s32 EventWrittenExam(const u16 *args) {
    s32 done = 0;
    u32 event;

    if (!RoomState.command_started) {
        s32 i;

        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.wait_frames = 0;
        InitExamScreen(&ExamScreen, &RoomNpcs, MessageText, 10);
        RoomState.frame_callback = ExamVBlank;
        ExamScreen.owns_vblank = 0;
        ClearScreenFade();
        RoomState.step = 0;
        RoomState.command_started = 1;
    }
    switch (SysState.exam_screen->result) {
        case 1:
            event = args[1];
            break;
        case 2:
            event = args[2];
            break;
        default:
            event = 0;
            break;
    }
    switch (RoomState.step) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                RoomCleanupForMenu(1);
                RoomState.step++;
            }
            break;
        case 1:
            RoomState.wait_frames = 0;
            if (RunExamSteps()) {
                SysState.written_exam_correct = LOW_BYTE(SysState.exam_screen->answers);
                RoomState.step++;
            }
            break;
        case 2:
            if (RoomMenuTransitionUpdate(event, 1) == 1) {
                RoomState.frame_callback = NULL;
                FadeScreenToBlack();
                RoomState.step++;
            }
            break;
        case 3:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) {
                done = 0;
                RoomState.step++;
            }
            break;
        case 4:
            if (event) {
                RoomState.script = GetEventScript(event);
                RoomState.script_jumped = 1;
            }
            done = 1;
            break;
    }
    return done;
}
