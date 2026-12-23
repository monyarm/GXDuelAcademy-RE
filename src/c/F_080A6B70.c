#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 Div(s32, s32);

/* a share in percent, rounded up but never to 100 */
u32 F_080A6B70(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 percent, questions;

    if (screen->unk_14 == 0 || (questions = screen->unk_C >> 8) == 0) percent = 0;
    else {
        percent = Div(screen->unk_18 * 100 << 8, screen->unk_14 * questions);
        if (percent <= 0x62FF && (percent & 0xFF)) percent = (percent >> 8) + 1;
        else percent >>= 8;
    }
    return percent;
}
