#include "global.h"

#if REGION_JP
typedef u32 Value; /* JP leaves the second argument and the result untruncated */
#else
typedef u16 Value;
#endif

Value SendLinkRecord(u16 *);

Value F_080DBC48(u16 a0, Value a1) {
    u16 buf[8];
    buf[0] = 0x8006;
    buf[1] = a0;
    buf[2] = a1;
    return SendLinkRecord(buf);
}
