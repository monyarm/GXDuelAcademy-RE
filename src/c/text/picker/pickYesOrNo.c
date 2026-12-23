#include "global.h"

extern const char *const yes_no_choices[];

void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);

/* asks yes or no, starting at `no` */
void PickYesOrNo(u16 no, u32 x, u32 y) {
    u32 option = 0;

    if (no == 1) option = 1;
    SetPickerOptions(2, option, yes_no_choices, NULL, x, y);
}
