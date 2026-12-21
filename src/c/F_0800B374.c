#include "global.h"
#include "structs/DuelState.h"

/* same code as F_0800AF94 */
typedef struct
{
    u8 unk0;
    u8 b0:4;
    u8 flag:1;
    u8 b1:3;
    u8 unk2;
    u8 unk3;
    u16 mode;
    u16 unk6;
    u32 val;
    u8 unkC;
    u8 unkD;
    u8 phase;
    u8 unkF;
} DuelState_t;

extern DuelState_t DuelState_ asm("DuelState");

s32 F_08090644(u16);

void F_0800B374(void) {
    if (F_08090644((u16)DuelState_.val) != 0) {
        DuelState_.flag = 0;
    }
}
