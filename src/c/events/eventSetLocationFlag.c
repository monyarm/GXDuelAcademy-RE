#include "global.h"
/* Event opcode 28: sets bit 0 of the 26-entry location record at SaveData+0x4E9C. */

void UpdateHeadChecksum(void);

extern u8 SaveData[];

s32 EventSetLocationFlag(u16 *p) {
    u8 *b = SaveData;
    b[p[0] * 4 + 0x4E9C] |= 1;
    UpdateHeadChecksum();
    return 1;
}
