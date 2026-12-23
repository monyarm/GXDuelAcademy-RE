#include "global.h"

extern u32 UnkRam_020214E0;

struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};
void ActionUnlinkCard(void) {
    u8 *p = (u8 *)&UnkRam_020214E0;
    UnlinkCard(*(u16 *)(p + 2));
    ((struct B *)(p + 0x910))->b = 0;
}
