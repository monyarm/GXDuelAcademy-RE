#include "global.h"
#include "structs/DuelState.h"

struct Overlay
{
    u8 pad[0x18];
    u8 b0:1;
    u8 f:4;
    u8 b5:3;
};

void F_08008B94(void) {
    struct Overlay *p = (struct Overlay *)&DuelState;
    if (p->f == 0) {
        p->f = 1;
    }
}
