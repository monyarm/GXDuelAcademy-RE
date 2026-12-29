#include "global.h"
#include "structs/EventWork.h"
#include "game/clamp.h"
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
void SetPickerOptions(u32 count, u32 chosen, const char **texts, void *callback, u32 x, u32 y);
const char *GameUiStringById(u32 id);
extern const char *MenuOptionTexts[];
s32 RunOptionPicker(void);
void StartCloseMiddleWindow(void);
u16 CloseMiddleWindow(void);
void ResetWindows(void);
u16 ShiftRoomBack(void);
void DrawDialogueWindow(void);

/* parameters: how many follow, the text to say or 0, the options' texts; the result is the option chosen, from 0 */
s32 EventMenu(const u16 *args) {
    s32 done = 0;
    u16 count = args[0] - 1;
    u32 text = args[1];
    const u16 *options = args + 2;
    u32 i;

    count = CLAMP(count, 1, 64);
    if (!RoomState.command_started) {
        if (text) EventWork.step = 0;
        else EventWork.step = 2;
        RoomState.command_started = 1;
    }
    switch (EventWork.step) {
        case 0:
            DialogFormatSetup(text, 0xB01, 0x81D);
            for (i = 0; i <= 1; i++) RoomNpcs.slides[i].speaking = 0;
            if (SysState.dialogue) SysState.dialogue->unused_198_4 = 1;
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
                const char **text_out;

                for (text_out = MenuOptionTexts, i = 0; i < count; i++)
                    *text_out++ = GameUiStringById(options[i]);
                InitOptionPicker(&EventWork.picker, &ScreenWork, 0x3C0, 15, 24, 0);
                SetPickerOptions(count, 0, MenuOptionTexts, NULL, 120, 140);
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
            EventWork.result--;
            done = 1;
            break;
    }
    return done;
}
