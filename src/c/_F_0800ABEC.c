#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelState.h"
s32 F_0808D060(u32);
struct DO
{
    u8 pad[0x562E];
    u8 b;
};
struct DB
{
    u8 a;
    u8 b;
};
void F_0800ABEC(void) {
    struct DO *d = (struct DO *)&Duelist;
    if (F_0808D060(((u32)d->b << 27) >> 29) != 0) {
        struct DB *p = (struct DB *)&DuelState;
        u32 mask = ~16;
        p->b &= mask;
    }
}
