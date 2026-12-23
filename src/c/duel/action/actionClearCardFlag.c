#include "global.h"
extern u8 UnkRam_020214E0[];
void ClearCardFlag(u32, u32, u32);
struct B
{
    u8 a:5;
    u8 b:1;
    u8 c:2;
};
void ActionClearCardFlag(void) {
    u16 *p = (u16 *)UnkRam_020214E0;
    ClearCardFlag((p[1] & 0x80) >> 7, p[1] & 0x7F, p[2]);
    ((struct B *)(UnkRam_020214E0 + 0x910))->b = 0;
}
