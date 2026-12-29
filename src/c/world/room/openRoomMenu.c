#include "global.h"
#include "structs/OptionPicker.h"
#include "flags.h"
#include "game/save.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

extern const u8 room_menu_lengths[];
extern const char *const room_menu_texts[][4];
u16 GetFlag(enum Flag flag);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);

s32 OpenRoomMenu(void) {
    if (!RoomState.step_started) {
        u32 cancel = GetFlag(FLAG_HOME_FOR_THE_NIGHT) == 1 ? OPTION_PICKER_CANCEL : 0;

        if (SaveData.today == 0) RoomState.menu = 0;
        else if (!GetFlag(FLAG_EXAM_TOPIC_ANNOUNCED)) RoomState.menu = 1;
        else RoomState.menu = 2;
        InitOptionPicker(&EventWork.picker, &ScreenWork, 0x3C0, 15, 24, OPTION_PICKER_MOSAIC | cancel);
        SetPickerOptions(room_menu_lengths[RoomState.menu], 0, room_menu_texts[RoomState.menu], NULL, 120,
                         80);
        EventWork.frames_left = 20;
        REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
        REG_WINOUT = WINCNT_BUILD(WINCNT_ALL, WINCNT_ALL | WINCNT_BLD);
        REG_WIN0H = WINDOW_RANGE(0, 240);
        REG_WIN0V = WINDOW_RANGE(80, 80);
        REG_DISPCNT |= DISPCNT_WIN0;
        REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG3) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDY = 0;
        RoomState.step_started = 1;
        return 0;
    } else {
        s32 height, darkness;

        EventWork.frames_left -= SAVE_ANIMATION_SPEED + 1;
        EventWork.frames_left = EventWork.frames_left < 0 ? 0 : EventWork.frames_left;
        height = 8 - Div(EventWork.frames_left * 8, 20);
        darkness = 8 - Div(EventWork.frames_left * 8, 20);
        REG_WIN0H = WINDOW_RANGE(0, 240);
        REG_WIN0V = WINDOW_RANGE_BYTES(88 - height, height + 88);
        REG_BLDY = darkness;
        if (EventWork.frames_left == 0) return 1;
        return 0;
    }
}
