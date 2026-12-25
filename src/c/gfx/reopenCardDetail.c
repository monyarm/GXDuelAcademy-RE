#include "global.h"
#include "game/screen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 ScreenWork_[] asm("ScreenWork");
u16 FadeOutCardDetail(void);
void OpenCardDetailScreen(u16 card, u16 a, const void *b, void *text_canvas);

u32 ReopenCardDetail(void) {
    if (FadeOutCardDetail()) {
        OpenCardDetailScreen(*(u16 *)&ScreenWork, 0, &NextScreen, ScreenWork_ + 0x10);
        REG_DISPCNT = 0;
        SysState.step_2 -= 2;
        SysState.step_3 = 0;
    }
    return 0;
}
