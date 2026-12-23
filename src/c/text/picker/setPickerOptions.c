#include "global.h"
#include "structs/OptionPicker.h"
#include "game/bg.h"
#include "structs/SysState.h"

void ClearOptionPicker(void);
void DrawPickerOption(u32 option);

/* gives the option picker its options and shows the one to start with */
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y) {
    struct OptionPicker *picker = SysState.option_picker;

    if (picker != NULL) {
        picker->count = count;
        picker->option = option;
        picker->texts = texts;
        picker->icons = icons;
        picker->x = x;
        picker->y = y;
        ClearOptionPicker();
        DrawPickerOption(option);
        picker->step = OPTION_PICKER_IDLE;
        picker->arrow_frame = 0;
    }
}
