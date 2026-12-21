#include "global.h"
#include "structs/DuelState.h"

struct Overlay
{
    u8 pad[0x63C];
    u16 f;
};

void F_080086EC(u32 a0) {
    u16 m = 1 << a0;
    struct Overlay *p = (struct Overlay *)&DuelState;
    p->f = p->f & ~m;
}
