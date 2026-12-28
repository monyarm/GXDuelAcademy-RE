#include "global.h"
#include "structs/DayState.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 DateTextCanvas[];
void SetTextCanvas(void *pixels);
void FadeScreenToBlack(void);
u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct Sprite **sprites);

/* skips it if today's date was shown already */
s32 InitDateDisplay(void) {
    if (!SysState.date_shown) {
        if (SysState.days_passed) SysState.days_passed--;
        SysState.days_passed = 0; /* so only the last of the days that passed is shown */
        SetTextCanvas(DateTextCanvas);
        InitSprites(&ScreenWork);
        FadeScreenToBlack();
        DayState.sprite_count =
            CreateDateSprites(SaveData.today - SysState.days_passed, 0, 0, DayState.sprites);
    } else {
        SysState.step_1 = 4;
    }
    return 1;
}
