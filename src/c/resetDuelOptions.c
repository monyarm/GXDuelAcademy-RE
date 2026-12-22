#include "global.h"
extern u8 UnkRam_02020630[];
struct O
{
    u8 pad0[0x348];
    u32 bits;
    u8 pad1[0x1DB04 - 0x34C];
    u16 f[20];
};
void ResetDuelOptions(void) {
    struct O *p = (struct O *)UnkRam_02020630;
    u32 z = 0;
    u16 *q = p->f;
    u32 n = 20;
    do {
        *q++ = z;
    } while (--n != 0);
    p->bits = 0;
}
