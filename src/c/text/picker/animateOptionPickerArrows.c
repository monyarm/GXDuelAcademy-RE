#include "global.h"
#include "structs/OptionPicker.h"
#include "game/bg.h"
#include "structs/SysState.h"

/* moves the light over the arrows of the option picker on: rotates colors 3 to 5 */
void AnimateOptionPickerArrows(void) {
    struct OptionPicker *picker = SysState.option_picker;
    u16 *color;
    u16 first;
    u32 i;

    if (picker) {
        if (picker->flags & OPTION_PICKER_ON_BG) color = (u16 *)((u8 *)&PLTT + 6 + picker->palette * 32);
        else color = (u16 *)((u8 *)&OBJ_PLTT + 6 + picker->palette * 32);
        first = *color;
        for (i = 1; i < 3; i++) {
            color[0] = color[1];
            color++;
        }
        *color = first;
    }
}
