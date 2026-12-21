#include "global.h"

u16 F_080DBBC0(u16 *);

u16 F_080DBC48(u16 a0, u16 a1) {
    u16 buf[8];
    buf[0] = 0x8006;
    buf[1] = a0;
    buf[2] = a1;
    return F_080DBBC0(buf);
}
