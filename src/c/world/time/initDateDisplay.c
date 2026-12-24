#include "global.h"
#include "structs/DayState.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 UnkRam_0202C5D0[];
void SetTextCanvas(void *pixels);
void F_080A7D64(void *sprites);
void FadeScreenToBlack(void);
u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct ObjWindowPiece **sprites);

/* makes the sprites of today's date, or skips it if it was shown already */
s32 InitDateDisplay(void) {
    if (!SysState.date_shown) {
        if (SysState.days_passed) SysState.days_passed--;
        SysState.days_passed = 0; /* so only the last of the days that passed is shown */
        SetTextCanvas(UnkRam_0202C5D0);
        F_080A7D64(&ScreenWork);
        FadeScreenToBlack();
        DayState.sprite_count =
            CreateDateSprites(SaveData.week_day - SysState.days_passed, 0, 0, DayState.sprites);
    } else {
        SysState.step_1 = 4;
    }
    return 1;
}
