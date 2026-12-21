#include "global.h"

extern u8 banlist[][8];

u8 *GetBanlistEntry(u16 a0) {
    s32 x = a0;
    if (x > 62) return 0;
    return (u8 *)banlist + a0 * 8;
}
