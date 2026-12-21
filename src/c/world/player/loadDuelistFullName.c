#include "global.h"

extern u8 UnkRam_02004CC8;
extern u8 *D_097F0BC8[] asm("D_097F0BB4 + 0x14");

u8 *LoadDuelistFullName(u32 idx) {
    if (idx == 0) {
        return (u8 *)((u32)&UnkRam_02004CC8);
    }
    if (idx <= 0x23) {
        return D_097F0BC8[idx];
    }
    return NULL;
}
