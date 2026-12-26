#include "global.h"
#include "structs/SysState.h"

s32 F_080D1F54(void);

s32 RunOpenedPackPage(void) {
    if (F_080D1F54()) return 1;
    if (SysState.keys_pressed & KEY_B) return 1;
    return 0;
}
