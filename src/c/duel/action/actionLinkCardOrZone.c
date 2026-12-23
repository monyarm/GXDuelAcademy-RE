#include "global.h"

extern u32 UnkRam_020214E0;

struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};
void ActionLinkCardOrZone(void) {
    u16 *p0;
    u8 *p1;
    p0 = (u16 *)&UnkRam_020214E0;
    p1 = (u8 *)&UnkRam_020214E0;
    LinkCardOrZone((u32)*p0 >> 15, p0[3], p0[1], p0[2]);
    ((struct B *)(p1 + 0x910))->b = 0;
}
