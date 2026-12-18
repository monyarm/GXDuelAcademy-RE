#include "global.h"
#include "structs/DuelState.h"

typedef struct {
    u8 unk0;
    u8 b0 : 4;
    u8 flag : 1;
    u8 b1 : 3;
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

s32 F_08099AB8(u16);
s32 F_08098A48(void);
s32 F_08098FA4(u32);
s32 F_0808E404(u32, u16);
s32 F_0808E964(u32, u32, u32);

void F_0800AF94(void);

void F_0800AF48(void);

void F_0800AF20(void) {
    u32 w;
    u32 hi;
    u16 lo;
    w = DuelState_.val;
    hi = w >> 16;
    lo = (u16)w;
    if (F_0808E404(hi, lo) != 0) {
        DuelState_.flag = 0;
    }
}

void F_0800AEE4(void);
