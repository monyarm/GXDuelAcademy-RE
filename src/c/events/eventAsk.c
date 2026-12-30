#include "global.h"
#include "structs/EventWork.h"
#include "game/event.h"
#include "structs/LayerManager.h"
#include "structs/OptionPicker.h"
#include "structs/RoomState.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void DialogFormatSetup(u32 text, u32 position, u32 size);
s32 DialogUpdateAndCheckBusy(void);
s32 StartRoomShift(void);
u16 ShiftRoomForOptions(void);
void StartOpenMiddleWindow(void);
u16 OpenMiddleWindow(void);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void PickYesOrNo(u16 no, u32 x, u32 y);
s32 RunOptionPicker(void);
void StartCloseMiddleWindow(void);
u16 CloseMiddleWindow(void);
void ResetWindows(void);
u16 ShiftRoomBack(void);
void DrawDialogueWindow(void);

s32 EventAsk(const u16 *args) {
    s32 done = 0;
    u32 text = args[0];
    u32 yes = args[1];
    u32 no = args[2];
    u32 i;

    if (!RoomState.command_started) {
        if (text) EventWork.step = 0;
        else EventWork.step = 2;
        RoomState.command_started = 1;
    }
    switch (EventWork.step) {
        case 0:
            DialogFormatSetup(text, 0xB01, 0x81D);
            for (i = 0; i <= 1; i++) RoomNpcs.slides[i].speaking = 0;
            if (SysState.dialogue) SysState.dialogue->ends_at_once = 1;
            EventWork.step++;
            break;
        case 1:
            if (DialogUpdateAndCheckBusy()) EventWork.step++;
            break;
        case 2:
            StartRoomShift();
            EventWork.step++;
            break;
        case 3:
            if (ShiftRoomForOptions() == 1) {
                StartOpenMiddleWindow();
                EventWork.step++;
            }
            break;
        case 4:
            if (OpenMiddleWindow() == 1) {
                InitOptionPicker(&EventWork.picker, &ScreenWork, 0x3C0, 15, 24, 0);
                PickYesOrNo(0, 120, 140);
                EventWork.step++;
            }
            break;
        case 5:
            EventWork.result = RunOptionPicker();
            if (EventWork.result) {
                StartCloseMiddleWindow();
                EventWork.step++;
            }
            break;
        case 6:
            RunOptionPicker();
            if (CloseMiddleWindow() == 1) {
                ResetWindows();
                EventWork.step++;
            }
            break;
        case 7:
            StartRoomShift();
            EventWork.step++;
            break;
        case 8:
            if (ShiftRoomBack() == 1) {
                DrawDialogueWindow();
                EventWork.step++;
            }
            break;
        case 9:
            if (EventWork.result == 1 && yes) {
                RoomState.script = GetEventScript(yes);
                RoomState.script_jumped = 1;
            } else if (EventWork.result == 2 && no) {
                RoomState.script = GetEventScript(no);
                RoomState.script_jumped = 1;
            }
            EventWork.step = 0;
            done = 1;
            break;
    }
    return done;
}
