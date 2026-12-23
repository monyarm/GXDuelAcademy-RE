#include "global.h"
#include "structs/OptionPicker.h"
#include "game/bg.h"
#include "structs/SysState.h"

s32 Div(s32 a, s32 b);
void ClearOptionPicker(void);
void DrawPickerOption(u32 option);

/* changes to another option of the option picker; 1 once it is shown */
u32 ChangePickerOption(u32 option) {
    struct OptionPicker *picker = SysState.option_picker;
    u32 done = 0;
    u32 change = picker->flags & OPTION_PICKER_CHANGE;

    if (picker == NULL) return 1;
    if (!picker->changing) {
        switch (change) {
            case OPTION_PICKER_MOSAIC:
                REG_MOSAIC = 0;
                if (picker->flags & OPTION_PICKER_ON_BG)
                    (&REG_BG0CNT)[picker->bg] = (&REG_BG0CNT)[picker->bg] | BGCNT_MOSAIC;
                break;
            case 0:
                ClearOptionPicker();
                break;
        }
        picker->timer = 12;
        picker->changing = 1;
    }
    switch (change) {
        case OPTION_PICKER_MOSAIC: {
            s32 left = --picker->timer;

            if (left != 0) {
                u16 mosaic;
                u32 size = Div((left > 6 ? 12 - picker->timer : picker->timer) * 15, 6);

                if (size > 15) size = 15;
                if (picker->timer == 6) {
                    ClearOptionPicker();
                    DrawPickerOption(option);
                }
                mosaic = picker->flags & OPTION_PICKER_ON_BG ? size << 4 | size : size << 8 | size << 12;
                REG_MOSAIC = mosaic;
            } else {
                if (picker->flags & OPTION_PICKER_ON_BG)
                    (&REG_BG0CNT)[picker->bg] = (&REG_BG0CNT)[picker->bg] & ~BGCNT_MOSAIC;
                REG_MOSAIC = left;
                done = 1;
            }
            break;
        }
        case 0:
        default:
            DrawPickerOption(option);
            done = 1;
            break;
    }
    if (done == 1) {
        picker->timer = 0;
        picker->changing = 0;
    }
    return done;
}
