#include "global.h"
#include "structs/SysState.h"

/* the picked option + 1; 0 as long as none is */
s32 GetPickedOption(void) {
    struct OptionPicker *picker = SysState.option_picker;

    if (picker->step > OPTION_PICKER_PICKED) return picker->option + 1;
    return 0;
}
