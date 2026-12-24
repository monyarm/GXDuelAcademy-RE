#include "global.h"
#include "structs/SaveData.h"

extern u8 UnkRam_03001844[];
u32 CreateDateSprites(u32, u32, u32, u32);

void F_0809C8FC(void) {
    u16 *p;
    u32 r = CreateDateSprites(SaveData.week_day, 240 << 2, 15, (u32)UnkRam_03001844);

    p = (u16 *)(UnkRam_03001844 - 36);
    p[10] = r;
}
