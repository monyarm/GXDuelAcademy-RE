#include "global.h"

extern u8 LifePoints;
struct P15
{
    u16 pad[0x12];
    u16 card:15;
    u16 rest:1;
};

void InflictDamage(s32, s32);
void QueueAction(s32);
s32 DrawDialogueNumber(s32, u16, s32);
s32 PlaySfx(s32);
void F_08051650(u8 *p, u8 v);

s32 EffectRockBombardment(u8 *a0);

s32 FindUpkeepCost(s32 arg0);

void F_08051650(u8 *p, u8 v);

s32 F_08051680(u8 *p, u32 v) {
    if ((p[0] & 1) == 0) {
        PlaySfx(1);
    }
    DrawDialogueNumber((p[0] & 1) ? 0x8001 : 1, v, 1);
    F_08051650(p, v);
    return 1;
}

void F_080516C8(u8 *p, u32 v);
