#include "global.h"

s32 QueueActionParams(s32, u16, s32);
s32 PlaySfx(s32);
void AddEffectTarget(u8 *p, u8 v);

void AddEffectTarget(u8 *p, u8 v);

s32 SelectEffectTarget(u8 *p, u32 v) {
    if ((p[0] & 1) == 0) {
        PlaySfx(1);
    }
    QueueActionParams((p[0] & 1) ? 0x8001 : 1, v, 1);
    AddEffectTarget(p, v);
    return 1;
}
