#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

struct Marks
{
    u8 unk_0[4];
    u16 count;
};
extern u8 UnkRam_0202C5D0[], UnkRam_03001808[];
void SetTextCanvas(void *pixels);
void F_080A7D64(void *sprites);
void FadeScreenToBlack(void);
u32 CreateDateSprites(u32 day, u32, u32, void *);

s32 F_080CCCEC(void) {
    if (!SysState.unk_222_0) {
        if (SysState.unk_21E) SysState.unk_21E--;
        SysState.unk_21E = 0;
        SetTextCanvas(UnkRam_0202C5D0);
        F_080A7D64(&ScreenWork);
        FadeScreenToBlack();
        ((struct Marks *)(UnkRam_03001808 - 8))->count =
            CreateDateSprites(SaveData.week_day - SysState.unk_21E, 0, 0, UnkRam_03001808);
    } else {
        SysState.step_1 = 4;
    }
    return 1;
}
